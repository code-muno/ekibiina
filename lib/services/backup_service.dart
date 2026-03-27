import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/member.dart';
import '../models/loan.dart';
import '../models/loan_payment.dart';
import '../models/cycle.dart';
import '../models/meeting.dart';
import '../models/deposit.dart';
import '../models/fine.dart';
import '../models/app_settings.dart';
import '../services/database_service.dart';

class BackupService {
  static final BackupService _instance = BackupService._internal();
  factory BackupService() => _instance;
  BackupService._internal();

  final _db = DatabaseService();

  Future<String> createBackup() async {
    final data = {
      'version': '1.0',
      'timestamp': DateTime.now().toIso8601String(),
      'members': _db
          .getMembers()
          .map(
            (m) => {
              'name': m.name,
              'phone': m.phone,
              'joinDate': m.joinDate.toIso8601String(),
              'shares': m.shares,
              'cycleId': m.cycleId,
            },
          )
          .toList(),
      'cycles': _db
          .getCycles()
          .map(
            (c) => {
              'name': c.name,
              'startDate': c.startDate.toIso8601String(),
              'endDate': c.endDate.toIso8601String(),
              'shareValue': c.shareValue,
              'defaultFine': c.defaultFine,
              'isActive': c.isActive,
            },
          )
          .toList(),
      'meetings': _db.getCycles().expand((cycle) {
        return _db
            .getMeetingsForCycle(cycle.key as int)
            .map(
              (m) => {
                'cycleId': m.cycleId,
                'date': m.date.toIso8601String(),
                'isClosed': m.isClosed,
              },
            );
      }).toList(),
      'deposits': _db.getCycles().expand((cycle) {
        return _db.getMeetingsForCycle(cycle.key as int).expand((meeting) {
          return _db
              .getDepositsForMeeting(meeting.key as int)
              .map(
                (d) => {
                  'memberId': d.memberId,
                  'meetingId': d.meetingId,
                  'cycleId': d.cycleId,
                  'amount': d.amount,
                  'shares': d.shares,
                  'date': d.date.toIso8601String(),
                },
              );
        });
      }).toList(),
      'loans': _db
          .getAllLoans()
          .map(
            (l) => {
              'memberId': l.memberId,
              'cycleId': l.cycleId,
              'principal': l.principal,
              'interest': l.interest,
              'dateIssued': l.dateIssued.toIso8601String(),
            },
          )
          .toList(),
      'loanPayments': _db.getAllLoans().expand((loan) {
        return _db
            .getPaymentsForLoan(loan.key as int)
            .map(
              (p) => {
                'loanId': p.loanId,
                'amount': p.amount,
                'date': p.date.toIso8601String(),
              },
            );
      }).toList(),
      'fines': _db.getCycles().expand((cycle) {
        return _db
            .getFinesForCycle(cycle.key as int)
            .map(
              (f) => {
                'memberId': f.memberId,
                'meetingId': f.meetingId,
                'cycleId': f.cycleId,
                'amount': f.amount,
                'reason': f.reason,
                'date': f.date.toIso8601String(),
              },
            );
      }).toList(),
    };

    final jsonString = jsonEncode(data);
    final directory = await getApplicationDocumentsDirectory();
    final fileName =
        'ekibiina_backup_${DateTime.now().millisecondsSinceEpoch}.json';
    final file = File('${directory.path}/$fileName');

    await file.writeAsString(jsonString);
    return file.path;
  }

  Future<void> restoreFromBackup(String filePath) async {
    final file = File(filePath);
    if (!await file.exists()) {
      throw Exception('Backup file not found');
    }

    final jsonString = await file.readAsString();
    final data = jsonDecode(jsonString);

    if (data['version'] != '1.0') {
      throw Exception('Unsupported backup version');
    }

    // Clear existing data
    await _db.clearAllData();

    // Restore cycles first (needed for foreign keys)
    final cycles = data['cycles'] as List;
    for (final cycleData in cycles) {
      final cycle = Cycle(
        name: cycleData['name'],
        startDate: DateTime.parse(cycleData['startDate']),
        endDate: DateTime.parse(cycleData['endDate']),
        shareValue: cycleData['shareValue'].toDouble(),
        defaultFine: cycleData['defaultFine'].toDouble(),
        isActive: cycleData['isActive'],
      );
      await _db.addCycle(cycle);
    }

    // Restore members
    final members = data['members'] as List;
    for (final memberData in members) {
      final member = Member(
        name: memberData['name'],
        phone: memberData['phone'],
        joinDate: DateTime.parse(memberData['joinDate']),
        shares: memberData['shares'],
        cycleId: memberData['cycleId'],
      );
      await _db.addMember(member);
    }

    // Restore meetings
    final meetings = data['meetings'] as List;
    for (final meetingData in meetings) {
      final meeting = Meeting(
        cycleId: meetingData['cycleId'],
        date: DateTime.parse(meetingData['date']),
        isClosed: meetingData['isClosed'],
      );
      await _db.addMeeting(meeting);
    }

    // Restore deposits
    final deposits = data['deposits'] as List;
    for (final depositData in deposits) {
      final deposit = Deposit(
        memberId: depositData['memberId'],
        meetingId: depositData['meetingId'],
        cycleId: depositData['cycleId'],
        amount: depositData['amount'].toDouble(),
        shares: depositData['shares'],
        date: DateTime.parse(depositData['date']),
      );
      await _db.addDeposit(deposit);
    }

    // Restore loans
    final loans = data['loans'] as List;
    for (final loanData in loans) {
      final loan = Loan(
        memberId: loanData['memberId'],
        cycleId: loanData['cycleId'],
        principal: loanData['principal'].toDouble(),
        interest: loanData['interest'].toDouble(),
        dateIssued: DateTime.parse(loanData['dateIssued']),
      );
      await _db.issueLoan(loan);
    }

    // Restore loan payments
    final loanPayments = data['loanPayments'] as List;
    for (final paymentData in loanPayments) {
      final payment = LoanPayment(
        loanId: paymentData['loanId'],
        amount: paymentData['amount'].toDouble(),
        date: DateTime.parse(paymentData['date']),
      );
      await _db.addLoanPayment(payment);
    }

    // Restore fines
    final fines = data['fines'] as List;
    for (final fineData in fines) {
      final fine = Fine(
        memberId: fineData['memberId'],
        meetingId: fineData['meetingId'],
        cycleId: fineData['cycleId'],
        amount: fineData['amount'].toDouble(),
        reason: fineData['reason'],
        date: DateTime.parse(fineData['date']),
      );
      await _db.addFine(fine);
    }
  }

  Future<List<String>> getBackupFiles() async {
    final directory = await getApplicationDocumentsDirectory();
    final files = directory
        .listSync()
        .where((file) {
          return file is File && file.path.contains('ekibiina_backup_');
        })
        .map((file) => file.path)
        .toList();

    return files;
  }
}
