import 'package:hive/hive.dart';

part 'meeting.g.dart';

@HiveType(typeId: 5)
class Meeting extends HiveObject {
  @HiveField(0)
  int cycleId;

  @HiveField(1)
  DateTime date;

  @HiveField(2)
  bool isClosed;

  Meeting({required this.cycleId, required this.date, this.isClosed = false});
}
