import 'package:hive/hive.dart';

part 'member.g.dart';

@HiveType(typeId: 0)
class Member extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String phone;

  @HiveField(2)
  DateTime joinDate;

  @HiveField(3)
  int shares;

  @HiveField(4)
  int? cycleId;

  Member({
    required this.name,
    required this.phone,
    required this.joinDate,
    this.shares = 1,
    this.cycleId,
  });
}
