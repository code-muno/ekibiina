import 'package:hive/hive.dart';

part 'loan.g.dart';

@HiveType(typeId: 2)
class Loan extends HiveObject {
  @HiveField(0)
  int memberId;

  @HiveField(1)
  int cycleId;

  @HiveField(2)
  double principal;

  @HiveField(3)
  double interest;

  @HiveField(4)
  DateTime dateIssued;

  Loan({
    required this.memberId,
    required this.cycleId,
    required this.principal,
    required this.interest,
    required this.dateIssued,
  });

  double balance(double paymentsTotal) {
    return principal + interest - paymentsTotal;
  }
}
