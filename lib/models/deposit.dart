import 'package:hive/hive.dart';

part 'deposit.g.dart';

@HiveType(typeId: 6)
class Deposit extends HiveObject {
  @HiveField(0)
  int memberId;

  @HiveField(1)
  int meetingId;

  @HiveField(2)
  int cycleId;

  @HiveField(3)
  double amount;

  @HiveField(4)
  int shares;

  @HiveField(5)
  DateTime date;

  Deposit({
    required this.memberId,
    required this.meetingId,
    required this.cycleId,
    required this.amount,
    required this.shares,
    required this.date,
  });
}
