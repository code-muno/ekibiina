// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deposit.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DepositAdapter extends TypeAdapter<Deposit> {
  @override
  final int typeId = 6;

  @override
  Deposit read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Deposit(
      memberId: fields[0] as int,
      meetingId: fields[1] as int,
      cycleId: fields[2] as int,
      amount: fields[3] as double,
      shares: fields[4] as int,
      date: fields[5] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, Deposit obj) {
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
      ..write(obj.shares)
      ..writeByte(5)
      ..write(obj.date);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DepositAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
