import 'package:flutter/material.dart';
import '../models/member.dart';
import '../models/deposit.dart';
import '../models/fine.dart';
import '../models/loan.dart';
import '../models/loan_payment.dart';
import '../models/meeting.dart';
import '../services/database_service.dart';

class MeetingModeScreen extends StatefulWidget {
  const MeetingModeScreen({super.key});

  @override
  State<MeetingModeScreen> createState() => _MeetingModeScreenState();
}

class _MeetingModeScreenState extends State<MeetingModeScreen> {
  final _db = DatabaseService();
  Meeting? _currentMeeting;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeMeeting();
  }

  Future<void> _initializeMeeting() async {
    final activeCycle = _db.getActiveCycle();
    if (activeCycle == null) {
      setState(() => _isLoading = false);
      return;
    }

    // Check if there's an open meeting for today
    final today = DateTime.now();
    final meetings = _db.getMeetingsForCycle(activeCycle.key as int);
    final todayMeeting = meetings
        .where(
          (m) =>
              m.date.year == today.year &&
              m.date.month == today.month &&
              m.date.day == today.day &&
              !m.isClosed,
        )
        .toList();

    if (todayMeeting.isEmpty) {
      // Create new meeting
      final meeting = Meeting(
        cycleId: activeCycle.key as int,
        date: today,
        isClosed: false,
      );
      final meetingKey = await _db.addMeeting(meeting);
      _currentMeeting = meeting;
      // Note: key is automatically assigned by Hive
    } else {
      _currentMeeting = todayMeeting.first;
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_currentMeeting == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Meeting Mode')),
        body: const Center(
          child: Text('No active cycle found.\nCreate a cycle first.'),
        ),
      );
    }

    final members = _db.getMembers();
    final deposits = _db.getDepositsForMeeting(_currentMeeting!.key as int);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weekly Meeting'),
        actions: [
          TextButton(
            onPressed: _closeMeeting,
            child: const Text(
              'Close Meeting',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: members.length,
        itemBuilder: (context, index) {
          final member = members[index];
          final memberDeposits = deposits
              .where((d) => d.memberId == member.key)
              .toList();
          final hasDeposit = memberDeposits.isNotEmpty;

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: ExpansionTile(
              title: Row(
                children: [
                  Text(member.name),
                  const Spacer(),
                  Icon(
                    hasDeposit ? Icons.check_circle : Icons.warning,
                    color: hasDeposit ? Colors.green : Colors.orange,
                  ),
                ],
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () => _recordDeposit(member),
                            icon: const Icon(Icons.savings),
                            label: const Text('Deposit'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: hasDeposit
                                  ? Colors.grey
                                  : Colors.green,
                            ),
                          ),
                          ElevatedButton.icon(
                            onPressed: () => _showLoanOptions(member),
                            icon: const Icon(Icons.credit_card),
                            label: const Text('Loan'),
                          ),
                          ElevatedButton.icon(
                            onPressed: () => _recordLoanPayment(member),
                            icon: const Icon(Icons.payment),
                            label: const Text('Payment'),
                          ),
                        ],
                      ),
                      if (hasDeposit) ...[
                        const SizedBox(height: 12),
                        Text(
                          'Deposit: Shs ${memberDeposits.first.amount.toStringAsFixed(0)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _recordDeposit(Member member) async {
    final activeCycle = _db.getActiveCycle();
    if (activeCycle == null) return;

    final amount = member.shares * activeCycle.shareValue;
    final deposit = Deposit(
      memberId: member.key as int,
      meetingId: _currentMeeting!.key as int,
      cycleId: activeCycle.key as int,
      amount: amount,
      shares: member.shares,
      date: DateTime.now(),
    );

    await _db.addDeposit(deposit);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Deposit recorded for ${member.name}')),
    );
  }

  void _showLoanOptions(Member member) {
    showModalBottomSheet(
      context: context,
      builder: (context) =>
          _LoanOptionsSheet(member: member, meeting: _currentMeeting!),
    );
  }

  void _recordLoanPayment(Member member) {
    final loans = _db.getMemberLoans(member.key as int);
    final activeLoans = loans.where((loan) {
      final balance = _db.getLoanBalance(loan.key as int);
      return balance > 0;
    }).toList();

    if (activeLoans.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No active loans for this member')),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (context) => _LoanPaymentSheet(
        member: member,
        loans: activeLoans,
        meeting: _currentMeeting!,
      ),
    );
  }

  void _closeMeeting() async {
    // Check for missing deposits and apply fines
    final members = _db.getMembers();
    final deposits = _db.getDepositsForMeeting(_currentMeeting!.key as int);
    final activeCycle = _db.getActiveCycle();

    if (activeCycle == null) return;

    for (final member in members) {
      final memberDeposits = deposits
          .where((d) => d.memberId == member.key)
          .toList();
      if (memberDeposits.isEmpty) {
        // Apply default fine
        final fine = Fine(
          memberId: member.key as int,
          meetingId: _currentMeeting!.key as int,
          cycleId: activeCycle.key as int,
          amount: activeCycle.defaultFine,
          reason: 'missed deposit',
          date: DateTime.now(),
        );
        await _db.addFine(fine);
      }
    }

    await _db.closeMeeting(_currentMeeting!.key as int);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Meeting closed successfully')),
    );
  }
}

class _LoanOptionsSheet extends StatelessWidget {
  final Member member;
  final Meeting meeting;

  const _LoanOptionsSheet({required this.member, required this.meeting});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${member.name} - Loan Options',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.add),
                label: const Text('Issue Loan'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              ),
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.list),
                label: const Text('View Loans'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LoanPaymentSheet extends StatefulWidget {
  final Member member;
  final List<Loan> loans;
  final Meeting meeting;

  const _LoanPaymentSheet({
    required this.member,
    required this.loans,
    required this.meeting,
  });

  @override
  State<_LoanPaymentSheet> createState() => _LoanPaymentSheetState();
}

class _LoanPaymentSheetState extends State<_LoanPaymentSheet> {
  final _paymentController = TextEditingController();
  Loan? _selectedLoan;

  @override
  void dispose() {
    _paymentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final db = DatabaseService();

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${widget.member.name} - Record Payment',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          DropdownButton<Loan>(
            isExpanded: true,
            hint: const Text('Select Loan'),
            value: _selectedLoan,
            items: widget.loans.map((loan) {
              final balance = db.getLoanBalance(loan.key as int);
              return DropdownMenuItem(
                value: loan,
                child: Text('Shs ${balance.toStringAsFixed(0)} remaining'),
              );
            }).toList(),
            onChanged: (loan) => setState(() => _selectedLoan = loan),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _paymentController,
            decoration: const InputDecoration(
              labelText: 'Payment Amount',
              border: OutlineInputBorder(),
              prefixText: 'Shs ',
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _recordPayment,
            child: const Text('Record Payment'),
          ),
        ],
      ),
    );
  }

  void _recordPayment() async {
    if (_selectedLoan == null) return;

    final amount = double.tryParse(_paymentController.text);
    if (amount == null || amount <= 0) return;

    final payment = LoanPayment(
      loanId: _selectedLoan!.key as int,
      amount: amount,
      date: DateTime.now(),
    );

    await DatabaseService().addLoanPayment(payment);
    Navigator.pop(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Payment recorded')));
  }
}
