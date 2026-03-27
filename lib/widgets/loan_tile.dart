import 'package:flutter/material.dart';
import '../models/loan.dart';
import '../services/database_service.dart';

class LoanTile extends StatelessWidget {
  final Loan loan;
  final String memberName;

  const LoanTile({super.key, required this.loan, required this.memberName});

  @override
  Widget build(BuildContext context) {
    final db = DatabaseService();
    final loanKey = loan.key as int;
    final repaid = db.getLoanPaidAmount(loanKey);
    final totalLoan = loan.principal + loan.interest;
    final remaining = loan.balance(repaid);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      memberName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Issued: ${loan.dateIssued.toString().split(' ')[0]}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: remaining > 0 ? Colors.orange : Colors.green,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    remaining > 0 ? 'ACTIVE' : 'PAID',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _LoanInfo(label: 'Total', value: 'Shs $totalLoan'),
                _LoanInfo(
                  label: 'Repaid',
                  value: 'Shs ${repaid.toStringAsFixed(0)}',
                ),
                _LoanInfo(
                  label: 'Remaining',
                  value: 'Shs ${remaining.toStringAsFixed(0)}',
                  isRemaining: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LoanInfo extends StatelessWidget {
  final String label;
  final String value;
  final bool isRemaining;

  const _LoanInfo({
    required this.label,
    required this.value,
    this.isRemaining = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isRemaining ? Colors.red : Colors.black,
          ),
        ),
      ],
    );
  }
}
