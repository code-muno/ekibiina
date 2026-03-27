import 'package:flutter/material.dart';
import '../models/member.dart';
import '../services/database_service.dart';
import '../services/calculation_service.dart';
import '../widgets/member_tile.dart';
import 'add_member_screen.dart';

class MembersScreen extends StatefulWidget {
  const MembersScreen({super.key});

  @override
  State<MembersScreen> createState() => _MembersScreenState();
}

class _MembersScreenState extends State<MembersScreen> {
  final _db = DatabaseService();
  final _calc = CalculationService();
  final _searchController = TextEditingController();
  String _filter = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Members')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              onChanged: (value) =>
                  setState(() => _filter = value.toLowerCase()),
              decoration: const InputDecoration(
                hintText: 'Search by name or phone',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(child: _buildMembersList()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddMemberScreen()),
          );
          if (result == true) {
            setState(() {});
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildMembersList() {
    final allMembers = _db.getMembers();
    final members = _filter.isEmpty
        ? allMembers
        : allMembers.where((m) {
            return m.name.toLowerCase().contains(_filter) ||
                m.phone.toLowerCase().contains(_filter);
          }).toList();

    if (members.isEmpty) {
      return const Center(
        child: Text(
          'No members found.\nTap + to add one.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      itemCount: members.length,
      itemBuilder: (context, index) {
        final member = members[index];
        final key = member.key as int;
        final totalSavings = _calc.getMemberTotalSavings(key);
        final outstandingLoan = _calc.getMemberOutstandingLoan(key);

        return MemberTile(
          member: member,
          totalSavings: totalSavings,
          outstandingLoan: outstandingLoan,
          onDelete: () => _deleteMember(key),
        );
      },
    );
  }

  void _deleteMember(int key) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Member?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              _db.deleteMember(key);
              Navigator.pop(context);
              setState(() {});
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Member deleted')));
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
