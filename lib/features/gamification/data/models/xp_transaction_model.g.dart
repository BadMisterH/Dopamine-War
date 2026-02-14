// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'xp_transaction_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class XpTransactionModelAdapter extends TypeAdapter<XpTransactionModel> {
  @override
  final int typeId = 1;

  @override
  XpTransactionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return XpTransactionModel(
      id: fields[0] as String,
      xpChange: fields[1] as int,
      transactionTypeIndex: fields[2] as int,
      reason: fields[3] as String?,
      timestamp: fields[4] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, XpTransactionModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.xpChange)
      ..writeByte(2)
      ..write(obj.transactionTypeIndex)
      ..writeByte(3)
      ..write(obj.reason)
      ..writeByte(4)
      ..write(obj.timestamp);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is XpTransactionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
