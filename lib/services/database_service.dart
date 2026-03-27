import 'package:hive/hive.dart';
import '../models/app_settings.dart';
import '../models/member.dart';
import '../models/loan.dart';
import '../models/loan_payment.dart';
import '../models/cycle.dart';
import '../models/meeting.dart';
import '../models/deposit.dart';
import '../models/fine.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  late Box<AppSettings> _settingsBox;
  late Box<Member> _membersBox;
  late Box<Loan> _loansBox;
  late Box<LoanPayment> _loanPaymentsBox;
  late Box<Cycle> _cyclesBox;
  late Box<Meeting> _meetingsBox;
  late Box<Deposit> _depositsBox;
  late Box<Fine> _finesBox;

  Future<void> init() async {
    _settingsBox = await Hive.openBox<AppSettings>('settings');
    _membersBox = await Hive.openBox<Member>('members');
    _loansBox = await Hive.openBox<Loan>('loans');
    _loanPaymentsBox = await Hive.openBox<LoanPayment>('loan_payments');
    _cyclesBox = await Hive.openBox<Cycle>('cycles');
    _meetingsBox = await Hive.openBox<Meeting>('meetings');
    _depositsBox = await Hive.openBox<Deposit>('deposits');
    _finesBox = await Hive.openBox<Fine>('fines');
  }

  // ============= SETTINGS =============
  AppSettings? getSettings() {
    if (_settingsBox.isEmpty) return null;
    return _settingsBox.getAt(0);
  }

  Future<void> saveSettings(AppSettings settings) async {
    if (_settingsBox.isEmpty) {
      await _settingsBox.add(settings);
    } else {
      await _settingsBox.putAt(0, settings);
    }
  }

  // ============= MEMBER OPERATIONS =============
  Future<int> addMember(Member member) async => _membersBox.add(member);

  List<Member> getMembers() => _membersBox.values.toList();

  Member? getMemberByKey(int key) => _membersBox.get(key);

  Future<void> deleteMember(int key) async => _membersBox.delete(key);

  Future<void> updateMember(int key, Member member) async =>
      _membersBox.put(key, member);

  // ============= CYCLE OPERATIONS =============
  Future<int> addCycle(Cycle cycle) async {
    if (cycle.isActive) {
      for (var existing in _cyclesBox.values) {
        if (existing.isActive) {
          existing.isActive = false;
          await existing.save();
        }
      }
    }
    return _cyclesBox.add(cycle);
  }

  List<Cycle> getCycles() => _cyclesBox.values.toList();

  Cycle? getActiveCycle() {
    final activeCycles = _cyclesBox.values.where((c) => c.isActive).toList();
    return activeCycles.isEmpty ? null : activeCycles.first;
  }

  // ============= MEETING OPERATIONS =============
  Future<int> addMeeting(Meeting meeting) async => _meetingsBox.add(meeting);

  List<Meeting> getMeetingsForCycle(int cycleKey) =>
      _meetingsBox.values.where((m) => m.cycleId == cycleKey).toList();

  Future<void> closeMeeting(int meetingKey) async {
    final meeting = _meetingsBox.get(meetingKey);
    if (meeting != null) {
      meeting.isClosed = true;
      await meeting.save();
    }
  }

  // ============= DEPOSITS OPERATIONS =============
  Future<int> addDeposit(Deposit deposit) async => _depositsBox.add(deposit);

  List<Deposit> getDepositsForMeeting(int meetingKey) =>
      _depositsBox.values.where((d) => d.meetingId == meetingKey).toList();

  List<Deposit> getDepositsForMember(int memberKey) =>
      _depositsBox.values.where((d) => d.memberId == memberKey).toList();

  // ============= FINE OPERATIONS =============
  Future<int> addFine(Fine fine) async => _finesBox.add(fine);

  List<Fine> getFinesForCycle(int cycleKey) =>
      _finesBox.values.where((f) => f.cycleId == cycleKey).toList();

  // ============= LOAN OPERATIONS =============
  Future<int> issueLoan(Loan loan) async => _loansBox.add(loan);

  List<Loan> getAllLoans() => _loansBox.values.toList();

  Loan? getLoanByKey(int key) => _loansBox.get(key);

  List<Loan> getMemberLoans(int memberKey) =>
      _loansBox.values.where((loan) => loan.memberId == memberKey).toList();

  Future<int> addLoanPayment(LoanPayment payment) async =>
      _loanPaymentsBox.add(payment);

  List<LoanPayment> getPaymentsForLoan(int loanKey) =>
      _loanPaymentsBox.values.where((p) => p.loanId == loanKey).toList();

  double getLoanPaidAmount(int loanKey) =>
      getPaymentsForLoan(loanKey).fold(0.0, (sum, p) => sum + p.amount);

  double getLoanBalance(int loanKey) {
    final loan = getLoanByKey(loanKey);
    if (loan == null) return 0.0;

    final paid = getLoanPaidAmount(loanKey);
    return loan.balance(paid);
  }

  // ============= BACKUP/EXPORT =============
  Future<void> clearAllData() async {
    await _settingsBox.clear();
    await _membersBox.clear();
    await _loansBox.clear();
    await _loanPaymentsBox.clear();
    await _cyclesBox.clear();
    await _meetingsBox.clear();
    await _depositsBox.clear();
    await _finesBox.clear();
  }
}
