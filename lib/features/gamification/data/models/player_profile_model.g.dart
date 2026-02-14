// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_profile_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlayerProfileModelAdapter extends TypeAdapter<PlayerProfileModel> {
  @override
  final int typeId = 0;

  @override
  PlayerProfileModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PlayerProfileModel(
      id: fields[0] as String,
      totalXp: fields[1] as int,
      currentLevelXp: fields[2] as int,
      currentLevel: fields[3] as String,
      stability: fields[4] as double,
      consecutiveResists: fields[5] as int,
      consecutiveFailures: fields[6] as int,
      totalResists: fields[7] as int,
      totalFailures: fields[8] as int,
      createdAt: fields[9] as DateTime,
      lastUpdatedAt: fields[10] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, PlayerProfileModel obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.totalXp)
      ..writeByte(2)
      ..write(obj.currentLevelXp)
      ..writeByte(3)
      ..write(obj.currentLevel)
      ..writeByte(4)
      ..write(obj.stability)
      ..writeByte(5)
      ..write(obj.consecutiveResists)
      ..writeByte(6)
      ..write(obj.consecutiveFailures)
      ..writeByte(7)
      ..write(obj.totalResists)
      ..writeByte(8)
      ..write(obj.totalFailures)
      ..writeByte(9)
      ..write(obj.createdAt)
      ..writeByte(10)
      ..write(obj.lastUpdatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlayerProfileModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
