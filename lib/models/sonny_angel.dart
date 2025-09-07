import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:uuid/uuid.dart';

part 'sonny_angel.g.dart';

@HiveType(typeId: 0)
@JsonSerializable()
class SonnyAngel extends HiveObject{
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String desc;

  @HiveField(2)
  final bool limitedEdition;

  @HiveField(3)
  final bool traded;

  @HiveField(4)
  final String image;

  @HiveField(5)
  final String uuid;

  SonnyAngel({
    required this.name,
    required this.desc,
    required this.limitedEdition,
    required this.traded,
    required this.image,
  }) : uuid = const Uuid().v4();

  // JSON serialization
  factory SonnyAngel.fromJson(Map<String, dynamic> json) => _$SonnyAngelFromJson(json);
  Map<String, dynamic> toJson() => _$SonnyAngelToJson(this);
}