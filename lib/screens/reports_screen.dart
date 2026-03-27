import 'package:flutter/material.dart';
import '../services/database_service.dart';
import '../services/calculation_service.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = DatabaseService();
    final calc = CalculationService();

    final members = db.getMembers();
    final totalSavings = calc.getTotalGroupSavings();
    final totalInterest = calc.getTotalInterestEarned();
    final totalLoansIssued = calc.getTotalLoansIssued();
    final totalOutstanding = calc.getTotalOutstandingLoans();
    final totalPool = calc.calculateTotalPool();

    return Scaffold(
      appBar: AppBar(title: const Text('Financial Reports')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Key metrics
            _MetricCard(
              title: 'Total Group Savings',
              value: 'Shs $totalSavings',
              color: Colors.green,
            ),
            const SizedBox(height: 12),
            _MetricCard(
              title: 'Total Interest Earned',
              value: 'Shs $totalInterest',
              color: Colors.blue,
            ),
            const SizedBox(height: 12),
            _MetricCard(
              title: 'Total Loans Issued',
              value: 'Shs $totalLoansIssued',
              color: Colors.orange,
            ),
            const SizedBox(height: 12),
            _MetricCard(
              title: 'Outstanding Loans',
              value: 'Shs $totalOutstanding',
              color: Colors.red,
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 24),
            // Year-end payout
            const Text(
              'Year-End Payout (Per Member)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ..._buildYearEndSummary(members, calc),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildYearEndSummary(List members, CalculationService calc) {
    final summary = calc.getYearEndSummary();
    List<Widget> widgets = [];

    if (summary.isEmpty) {
      widgets.add(const Center(child: Text('No data yet')));
      return widgets;
    }

    summary.forEach((memberKey, payout) {
      final member = DatabaseService().getMemberByKey(memberKey);
      final outstanding = calc.getMemberOutstandingLoan(memberKey);

      widgets.add(
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      member?.name ?? 'Unknown',
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      'Shs ${payout.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Outstanding loan: Shs ${outstanding.toStringAsFixed(0)}',
                  style: const TextStyle(fontSize: 13, color: Colors.red),
                ),
              ],
            ),
          ),
        ),
      );
      widgets.add(const SizedBox(height: 8));
    });

    return widgets;
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontSize: 14)),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
