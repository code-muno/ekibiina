import 'package:hive/hive.dart';

part 'cycle.g.dart';

@HiveType(typeId: 4)
class Cycle extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  DateTime startDate;

  @HiveField(2)
  DateTime endDate;

  @HiveField(3)
  double shareValue;

  @HiveField(4)
  double defaultFine;

  @HiveField(5)
  bool isActive;

  Cycle({
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.shareValue,
    required this.defaultFine,
    this.isActive = true,
  });
}
