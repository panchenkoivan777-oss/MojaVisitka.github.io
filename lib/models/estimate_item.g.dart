// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'estimate_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EstimateItem _$EstimateItemFromJson(Map<String, dynamic> json) => EstimateItem(
  id: json['id'] as String,
  roomId: json['roomId'] as String,
  materialId: json['materialId'] as String?,
  laborId: json['laborId'] as String?,
  title: json['title'] as String,
  quantity: (json['quantity'] as num).toDouble(),
  unit: json['unit'] as String,
  materialPurchasePrice:
      (json['materialPurchasePrice'] as num?)?.toDouble() ?? 0.0,
  materialCost: (json['materialCost'] as num).toDouble(),
  laborTime: (json['laborTime'] as num).toDouble(),
  laborRate: (json['laborRate'] as num).toDouble(),
  internalLaborRate: (json['internalLaborRate'] as num?)?.toDouble() ?? 0.0,
  surfaceType: $enumDecodeNullable(_$SurfaceTypeEnumMap, json['surfaceType']),
);

Map<String, dynamic> _$EstimateItemToJson(EstimateItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'roomId': instance.roomId,
      'materialId': instance.materialId,
      'laborId': instance.laborId,
      'title': instance.title,
      'quantity': instance.quantity,
      'unit': instance.unit,
      'materialPurchasePrice': instance.materialPurchasePrice,
      'materialCost': instance.materialCost,
      'laborTime': instance.laborTime,
      'laborRate': instance.laborRate,
      'internalLaborRate': instance.internalLaborRate,
      'surfaceType': _$SurfaceTypeEnumMap[instance.surfaceType],
    };

const _$SurfaceTypeEnumMap = {
  SurfaceType.drywall: 'drywall',
  SurfaceType.brick: 'brick',
  SurfaceType.aeratedConcrete: 'aeratedConcrete',
  SurfaceType.concrete: 'concrete',
  SurfaceType.stone: 'stone',
  SurfaceType.custom: 'custom',
};
