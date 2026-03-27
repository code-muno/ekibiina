import 'package:hive/hive.dart';

part 'fine.g.dart';

@HiveType(typeId: 7)
class Fine extends HiveObject {
  @HiveField(0)
  int memberId;

  @HiveField(1)
  int meetingId;

  @HiveField(2)
  int cycleId;

  @HiveField(3)
  double amount;

  @HiveField(4)
  String reason;

  @HiveField(5)
  DateTime date;

  Fine({
    required this.memberId,
    required this.meetingId,
    required this.cycleId,
    required this.amount,
    required this.reason,
    required this.date,
  });
}
