import 'package:flutter/material.dart';
import '../models/member.dart';
import '../models/loan.dart';
import '../models/loan_payment.dart';
import '../services/database_service.dart';

class LoansScreen extends StatefulWidget {
  const LoansScreen({super.key});

  @override
  State<LoansScreen> createState() => _LoansScreenState();
}

class _LoansScreenState extends State<LoansScreen> {
  final _db = DatabaseService();
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Loans'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Issue Loan'),
              Tab(text: 'Record Payment'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _IssueLoanTab(db: _db),
            _RecordPaymentTab(db: _db),
          ],
        ),
      ),
    );
  }
}

class _IssueLoanTab extends StatefulWidget {
  final DatabaseService db;
  const _IssueLoanTab({required this.db});

  @override
  State<_IssueLoanTab> createState() => __IssueLoanTabState();
}

class __IssueLoanTabState extends State<_IssueLoanTab> {
  final _principalController = TextEditingController();
  final _interestController = TextEditingController();
  Member? _selectedMember;
  int? _selectedMemberKey;

  @override
  void dispose() {
    _principalController.dispose();
    _interestController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final members = widget.db.getMembers();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          DropdownButton<int>(
            isExpanded: true,
            hint: const Text('Select Member'),
            value: _selectedMemberKey,
            items: List.generate(
              members.length,
              (index) => DropdownMenuItem(
                value: members[index].key as int,
                child: Text(members[index].name),
              ),
            ),
            onChanged: (key) {
              setState(() {
                _selectedMemberKey = key;
                _selectedMember = widget.db.getMemberByKey(key!);
              });
            },
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _principalController,
            decoration: const InputDecoration(
              labelText: 'Principal Amount',
              border: OutlineInputBorder(),
              prefixText: 'Shs ',
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _interestController,
            decoration: const InputDecoration(
              labelText: 'Interest Amount',
              border: OutlineInputBorder(),
              prefixText: 'Shs ',
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              onPressed: _issueLoan,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text(
                'Issue Loan',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _issueLoan() async {
    if (_selectedMemberKey == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select a member')));
      return;
    }

    try {
      final principal = double.parse(_principalController.text.trim());
      final interest = double.parse(_interestController.text.trim());
      final activeCycle = widget.db.getActiveCycle();

      if (activeCycle == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Create an active cycle first')),
        );
        return;
      }

      final loan = Loan(
        memberId: _selectedMemberKey!,
        cycleId: activeCycle.key as int,
        principal: principal,
        interest: interest,
        dateIssued: DateTime.now(),
      );

      await widget.db.issueLoan(loan);
      _principalController.clear();
      _interestController.clear();
      setState(() => _selectedMemberKey = null);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Loan issued successfully')));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid input')));
    }
  }
}

class _RecordPaymentTab extends StatefulWidget {
  final DatabaseService db;
  const _RecordPaymentTab({required this.db});

  @override
  State<_RecordPaymentTab> createState() => __RecordPaymentTabState();
}

class __RecordPaymentTabState extends State<_RecordPaymentTab> {
  final _paymentController = TextEditingController();
  Loan? _selectedLoan;
  int? _selectedLoanKey;

  @override
  void dispose() {
    _paymentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final allLoans = widget.db.getAllLoans();
    final activeLoans = allLoans.asMap().entries.where((e) {
      final loanKey = e.key;
      final balance = widget.db.getLoanBalance(loanKey);
      return balance > 0;
    }).toList();

    if (activeLoans.isEmpty) {
      return const Center(child: Text('No active loans'));
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text('Select Loan to Record Payment'),
          const SizedBox(height: 12),
          DropdownButton<int>(
            isExpanded: true,
            hint: const Text('Choose a loan'),
            value: _selectedLoanKey,
            items: List.generate(activeLoans.length, (index) {
              final entry = activeLoans[index];
              final loan = entry.value;
              final loanKey = entry.key;
              final member = widget.db.getMemberByKey(loan.memberId);
              final balance = widget.db.getLoanBalance(loanKey);
              return DropdownMenuItem(
                value: loanKey,
                child: Text(
                  '${member?.name ?? "Unknown"} - Shs ${balance.toStringAsFixed(0)} remaining',
                ),
              );
            }),
            onChanged: (key) {
              setState(() {
                _selectedLoanKey = key;
                _selectedLoan = allLoans[key!];
              });
            },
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
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              onPressed: _recordPayment,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text(
                'Record Payment',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _recordPayment() async {
    if (_selectedLoan == null || _selectedLoanKey == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select a loan')));
      return;
    }

    try {
      final paymentAmount = double.parse(_paymentController.text.trim());
      final payment = LoanPayment(
        loanId: _selectedLoanKey!,
        amount: paymentAmount,
        date: DateTime.now(),
      );
      await widget.db.addLoanPayment(payment);
      _paymentController.clear();
      setState(() => _selectedLoanKey = null);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Payment recorded')));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid input')));
    }
  }
}
