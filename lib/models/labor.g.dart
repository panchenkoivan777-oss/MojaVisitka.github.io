// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LaborItem _$LaborItemFromJson(Map<String, dynamic> json) => LaborItem(
  id: json['id'] as String,
  name: json['name'] as String,
  category: json['category'] as String,
  unit: json['unit'] as String,
  role: json['role'] as String,
  timePerUnit: (json['timePerUnit'] as num).toDouble(),
  surfaceTimeFactors: (json['surfaceTimeFactors'] as Map<String, dynamic>?)
      ?.map(
        (k, e) => MapEntry(
          $enumDecode(_$SurfaceTypeEnumMap, k),
          (e as num).toDouble(),
        ),
      ),
  clientRate: (json['clientRate'] as num).toDouble(),
  internalRate: (json['internalRate'] as num).toDouble(),
  contractorRate: (json['contractorRate'] as num).toDouble(),
);

Map<String, dynamic> _$LaborItemToJson(LaborItem instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'category': instance.category,
  'unit': instance.unit,
  'role': instance.role,
  'timePerUnit': instance.timePerUnit,
  'surfaceTimeFactors': instance.surfaceTimeFactors?.map(
    (k, e) => MapEntry(_$SurfaceTypeEnumMap[k]!, e),
  ),
  'clientRate': instance.clientRate,
  'internalRate': instance.internalRate,
  'contractorRate': instance.contractorRate,
};

const _$SurfaceTypeEnumMap = {
  SurfaceType.drywall: 'drywall',
  SurfaceType.brick: 'brick',
  SurfaceType.aeratedConcrete: 'aeratedConcrete',
  SurfaceType.concrete: 'concrete',
  SurfaceType.stone: 'stone',
  SurfaceType.custom: 'custom',
};
