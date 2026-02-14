// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interception_event_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class InterceptionEventModelAdapter
    extends TypeAdapter<InterceptionEventModel> {
  @override
  final int typeId = 2;

  @override
  InterceptionEventModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return InterceptionEventModel(
      id: fields[0] as String,
      appPackageName: fields[1] as String,
      appName: fields[2] as String,
      reflectionText: fields[3] as String,
      userChoiceIndex: fields[4] as int,
      xpGained: fields[5] as int,
      timestamp: fields[6] as DateTime,
      reflectionDurationSeconds: fields[7] as int,
    );
  }

  @override
  void write(BinaryWriter writer, InterceptionEventModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.appPackageName)
      ..writeByte(2)
      ..write(obj.appName)
      ..writeByte(3)
      ..write(obj.reflectionText)
      ..writeByte(4)
      ..write(obj.userChoiceIndex)
      ..writeByte(5)
      ..write(obj.xpGained)
      ..writeByte(6)
      ..write(obj.timestamp)
      ..writeByte(7)
      ..write(obj.reflectionDurationSeconds);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InterceptionEventModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
