import 'package:flutter/material.dart';
import '../models/cycle.dart';
import '../services/database_service.dart';

class CyclesScreen extends StatefulWidget {
  const CyclesScreen({super.key});

  @override
  State<CyclesScreen> createState() => _CyclesScreenState();
}

class _CyclesScreenState extends State<CyclesScreen> {
  final _db = DatabaseService();

  @override
  Widget build(BuildContext context) {
    final cycles = _db.getCycles();

    return Scaffold(
      appBar: AppBar(title: const Text('VSLA Cycles')),
      body: cycles.isEmpty
          ? const Center(
              child: Text(
                'No cycles yet.\nTap + to create your first cycle.',
                textAlign: TextAlign.center,
              ),
            )
          : ListView.builder(
              itemCount: cycles.length,
              itemBuilder: (context, index) {
                final cycle = cycles[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  child: ListTile(
                    title: Text(cycle.name),
                    subtitle: Text(
                      '${cycle.startDate.toString().split(' ')[0]} - ${cycle.endDate.toString().split(' ')[0]}',
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: cycle.isActive ? Colors.green : Colors.grey,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        cycle.isActive ? 'ACTIVE' : 'INACTIVE',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    onTap: () => _showCycleDetails(cycle),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _createNewCycle,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _createNewCycle() {
    showDialog(
      context: context,
      builder: (context) => const _CreateCycleDialog(),
    ).then((result) {
      if (result == true) {
        setState(() {});
      }
    });
  }

  void _showCycleDetails(Cycle cycle) {
    showDialog(
      context: context,
      builder: (context) => _CycleDetailsDialog(cycle: cycle),
    );
  }
}

class _CreateCycleDialog extends StatefulWidget {
  const _CreateCycleDialog();

  @override
  State<_CreateCycleDialog> createState() => _CreateCycleDialogState();
}

class _CreateCycleDialogState extends State<_CreateCycleDialog> {
  final _nameController = TextEditingController();
  final _shareValueController = TextEditingController();
  final _fineController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void dispose() {
    _nameController.dispose();
    _shareValueController.dispose();
    _fineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create New Cycle'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Cycle Name'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _shareValueController,
              decoration: const InputDecoration(
                labelText: 'Share Value',
                prefixText: 'Shs ',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _fineController,
              decoration: const InputDecoration(
                labelText: 'Default Fine',
                prefixText: 'Shs ',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => _selectDate(true),
                    child: Text(
                      _startDate == null
                          ? 'Start Date'
                          : _startDate!.toString().split(' ')[0],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextButton(
                    onPressed: () => _selectDate(false),
                    child: Text(
                      _endDate == null
                          ? 'End Date'
                          : _endDate!.toString().split(' ')[0],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(onPressed: _saveCycle, child: const Text('Create')),
      ],
    );
  }

  void _selectDate(bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      setState(() {
        if (isStart) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  void _saveCycle() async {
    final name = _nameController.text.trim();
    final shareValue = double.tryParse(_shareValueController.text);
    final fine = double.tryParse(_fineController.text);

    if (name.isEmpty ||
        shareValue == null ||
        fine == null ||
        _startDate == null ||
        _endDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    final cycle = Cycle(
      name: name,
      startDate: _startDate!,
      endDate: _endDate!,
      shareValue: shareValue,
      defaultFine: fine,
      isActive: true,
    );

    await DatabaseService().addCycle(cycle);
    Navigator.pop(context, true);
  }
}

class _CycleDetailsDialog extends StatelessWidget {
  final Cycle cycle;

  const _CycleDetailsDialog({required this.cycle});

  @override
  Widget build(BuildContext context) {
    final db = DatabaseService();
    final meetings = db.getMeetingsForCycle(cycle.key as int);
    final deposits = meetings
        .expand((m) => db.getDepositsForMeeting(m.key as int))
        .toList();
    final fines = db.getFinesForCycle(cycle.key as int);

    final totalDeposits = deposits.fold(0.0, (sum, d) => sum + d.amount);
    final totalFines = fines.fold(0.0, (sum, f) => sum + f.amount);

    return AlertDialog(
      title: Text(cycle.name),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Period: ${cycle.startDate.toString().split(' ')[0]} - ${cycle.endDate.toString().split(' ')[0]}',
            ),
            const SizedBox(height: 8),
            Text('Share Value: Shs ${cycle.shareValue.toStringAsFixed(0)}'),
            Text('Default Fine: Shs ${cycle.defaultFine.toStringAsFixed(0)}'),
            const SizedBox(height: 16),
            const Text(
              'Cycle Summary:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('Meetings: ${meetings.length}'),
            Text('Total Deposits: Shs ${totalDeposits.toStringAsFixed(0)}'),
            Text('Total Fines: Shs ${totalFines.toStringAsFixed(0)}'),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
