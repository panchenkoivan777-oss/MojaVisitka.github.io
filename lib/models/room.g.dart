// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Room _$RoomFromJson(Map<String, dynamic> json) => Room(
  id: json['id'] as String,
  name: json['name'] as String,
  defaultSurfaceType:
      $enumDecodeNullable(_$SurfaceTypeEnumMap, json['defaultSurfaceType']) ??
      SurfaceType.concrete,
);

Map<String, dynamic> _$RoomToJson(Room instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'defaultSurfaceType': _$SurfaceTypeEnumMap[instance.defaultSurfaceType]!,
};

const _$SurfaceTypeEnumMap = {
  SurfaceType.drywall: 'drywall',
  SurfaceType.brick: 'brick',
  SurfaceType.aeratedConcrete: 'aeratedConcrete',
  SurfaceType.concrete: 'concrete',
  SurfaceType.stone: 'stone',
  SurfaceType.custom: 'custom',
};
