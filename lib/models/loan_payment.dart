import 'package:hive/hive.dart';

part 'loan_payment.g.dart';

@HiveType(typeId: 8)
class LoanPayment extends HiveObject {
  @HiveField(0)
  int loanId;

  @HiveField(1)
  double amount;

  @HiveField(2)
  DateTime date;

  LoanPayment({required this.loanId, required this.amount, required this.date});
}
