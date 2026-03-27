import 'package:hive/hive.dart';

part 'saving.g.dart';

@HiveType(typeId: 1)
class Saving extends HiveObject {
  @HiveField(0)
  String memberId;

  @HiveField(1)
  double amount;

  @HiveField(2)
  DateTime date;

  Saving({required this.memberId, required this.amount, required this.date});
}
