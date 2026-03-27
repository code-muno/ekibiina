import 'package:flutter/material.dart';
import 'members_screen.dart';
import 'savings_screen.dart';
import 'loans_screen.dart';
import 'reports_screen.dart';
import 'meeting_mode_screen.dart';
import 'cycles_screen.dart';
import 'backup_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ekibiina - Village Savings'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Welcome message
            const Text(
              'Welcome, Treasurer!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            // Main navigation buttons
            _NavButton(
              label: 'Meeting Mode',
              icon: Icons.event,
              color: Colors.purple,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MeetingModeScreen(),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _NavButton(
              label: 'Cycles',
              icon: Icons.calendar_today,
              color: Colors.indigo,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CyclesScreen()),
              ),
            ),
            const SizedBox(height: 16),
            _NavButton(
              label: 'Members',
              icon: Icons.people,
              color: Colors.blue,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MembersScreen()),
              ),
            ),
            const SizedBox(height: 16),
            _NavButton(
              label: 'Savings',
              icon: Icons.savings,
              color: Colors.green,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SavingsScreen()),
              ),
            ),
            const SizedBox(height: 16),
            _NavButton(
              label: 'Loans',
              icon: Icons.credit_card,
              color: Colors.orange,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoansScreen()),
              ),
            ),
            const SizedBox(height: 16),
            _NavButton(
              label: 'Reports',
              icon: Icons.bar_chart,
              color: Colors.teal,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ReportsScreen()),
              ),
            ),
            const SizedBox(height: 16),
            _NavButton(
              label: 'Backup',
              icon: Icons.backup,
              color: Colors.brown,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const BackupScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Large, simple navigation button
class _NavButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const _NavButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 80,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: Colors.white),
            const SizedBox(width: 16),
            Text(
              label,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
