// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fine.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FineAdapter extends TypeAdapter<Fine> {
  @override
  final int typeId = 7;

  @override
  Fine read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Fine(
      memberId: fields[0] as int,
      meetingId: fields[1] as int,
      cycleId: fields[2] as int,
      amount: fields[3] as double,
      reason: fields[4] as String,
      date: fields[5] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, Fine obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.memberId)
      ..writeByte(1)
      ..write(obj.meetingId)
      ..writeByte(2)
      ..write(obj.cycleId)
      ..writeByte(3)
      ..write(obj.amount)
      ..writeByte(4)
      ..write(obj.reason)
      ..writeByte(5)
      ..write(obj.date);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FineAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
