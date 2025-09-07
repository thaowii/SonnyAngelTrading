// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sonny_angel.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SonnyAngelAdapter extends TypeAdapter<SonnyAngel> {
  @override
  final int typeId = 0;

  @override
  SonnyAngel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SonnyAngel(
      name: fields[0] as String,
      desc: fields[1] as String,
      limitedEdition: fields[2] as bool,
      traded: fields[3] as bool,
      image: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, SonnyAngel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.desc)
      ..writeByte(2)
      ..write(obj.limitedEdition)
      ..writeByte(3)
      ..write(obj.traded)
      ..writeByte(4)
      ..write(obj.image);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SonnyAngelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SonnyAngel _$SonnyAngelFromJson(Map<String, dynamic> json) => SonnyAngel(
      name: json['name'] as String,
      desc: json['desc'] as String,
      limitedEdition: json['limitedEdition'] as bool,
      traded: json['traded'] as bool,
      image: json['image'] as String,
    );

Map<String, dynamic> _$SonnyAngelToJson(SonnyAngel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'desc': instance.desc,
      'limitedEdition': instance.limitedEdition,
      'traded': instance.traded,
      'image': instance.image,
    };
