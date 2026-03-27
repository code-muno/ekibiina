import '../models/loan.dart';
import '../models/member.dart';
import 'database_service.dart';

class CalculationService {
  static final CalculationService _instance = CalculationService._internal();
  factory CalculationService() => _instance;
  CalculationService._internal();

  final _db = DatabaseService();

  List<double> _memberDeposits(int memberKey) {
    final member = _db.getMemberByKey(memberKey);
    if (member == null) return [];

    final deposits = _db.getDepositsForMember(memberKey);
    return deposits.map((d) => d.amount).toList();
  }

  double getMemberTotalSavings(int memberKey) {
    return _memberDeposits(memberKey).fold(0.0, (sum, value) => sum + value);
  }

  double getMemberOutstandingLoan(int memberKey) {
    final loans = _db.getMemberLoans(memberKey);
    double outstanding = 0.0;
    for (var loan in loans) {
      final loanKey = loan.key as int;
      final balance = _db.getLoanBalance(loanKey);
      if (balance > 0) outstanding += balance;
    }
    return outstanding;
  }

  double getTotalGroupSavings() {
    final members = _db.getMembers();
    return members.fold(
      0.0,
      (sum, m) => sum + getMemberTotalSavings(m.key as int),
    );
  }

  double getTotalInterestEarned() {
    final allLoans = _db.getAllLoans();
    return allLoans.fold(0.0, (sum, loan) => sum + loan.interest);
  }

  double getTotalLoansIssued() {
    final allLoans = _db.getAllLoans();
    return allLoans.fold(0.0, (sum, loan) => sum + loan.principal);
  }

  double getTotalOutstandingLoans() {
    final allLoans = _db.getAllLoans();
    double total = 0.0;
    for (var loan in allLoans) {
      final loanKey = loan.key as int;
      final balance = _db.getLoanBalance(loanKey);
      if (balance > 0) total += balance;
    }
    return total;
  }

  double calculateTotalPool() {
    return getTotalGroupSavings() + getTotalInterestEarned();
  }

  double calculateMemberYearEndShare(int memberKey) {
    final memberSavings = getMemberTotalSavings(memberKey);
    final totalSavings = getTotalGroupSavings();
    if (totalSavings == 0) return 0.0;
    return (memberSavings / totalSavings) * calculateTotalPool();
  }

  Map<int, double> getYearEndSummary() {
    final members = _db.getMembers();
    final summary = <int, double>{};

    for (var member in members) {
      final key = member.key;
      if (key != null) {
        summary[key as int] = calculateMemberYearEndShare(key);
      }
    }

    return summary;
  }
}
