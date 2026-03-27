import 'package:flutter/material.dart';
import '../models/member.dart';
import '../models/deposit.dart';
import '../services/database_service.dart';

class SavingsScreen extends StatefulWidget {
  const SavingsScreen({super.key});

  @override
  State<SavingsScreen> createState() => _SavingsScreenState();
}

class _SavingsScreenState extends State<SavingsScreen> {
  final _db = DatabaseService();
  final _amountController = TextEditingController();
  Member? _selectedMember;
  int? _selectedMemberKey;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final members = _db.getMembers();

    return Scaffold(
      appBar: AppBar(title: const Text('Record Savings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Member selector
            const Text(
              'Select Member',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            DropdownButton<int>(
              isExpanded: true,
              hint: const Text('Choose a member'),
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
                  _selectedMember = _db.getMemberByKey(key!);
                });
              },
            ),
            const SizedBox(height: 24),
            // Amount input
            const SizedBox(height: 12),
            const Text(
              'This records the committed share deposit for the member.',
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: _recordSaving,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: const Text(
                  'Record Deposit',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _recordSaving() async {
    if (_selectedMemberKey == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select a member')));
      return;
    }

    final member = _db.getMemberByKey(_selectedMemberKey!);
    final activeCycle = _db.getActiveCycle();

    if (member == null || activeCycle == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Member or active cycle not found')),
      );
      return;
    }

    final amount = member.shares * activeCycle.shareValue;

    final deposit = Deposit(
      memberId: _selectedMemberKey!,
      meetingId: 0,
      cycleId: activeCycle.key as int,
      amount: amount,
      shares: member.shares,
      date: DateTime.now(),
    );

    await _db.addDeposit(deposit);
    setState(() => _selectedMemberKey = null);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deposit recorded Shs ${amount.toStringAsFixed(0)}'),
      ),
    );
  }
}
