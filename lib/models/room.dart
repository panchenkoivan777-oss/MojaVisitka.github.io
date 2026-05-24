import 'package:json_annotation/json_annotation.dart';
import 'labor.dart';

part 'room.g.dart';

@JsonSerializable()
class Room {
  final String id;
  final String name;
  final SurfaceType defaultSurfaceType;

  Room({
    required this.id,
    required this.name,
    this.defaultSurfaceType = SurfaceType.concrete,
  });

  factory Room.fromJson(Map<String, dynamic> json) => _$RoomFromJson(json);
  Map<String, dynamic> toJson() => _$RoomToJson(this);
}
