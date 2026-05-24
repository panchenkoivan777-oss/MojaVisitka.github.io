// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MaterialItem _$MaterialItemFromJson(Map<String, dynamic> json) => MaterialItem(
  id: json['id'] as String,
  name: json['name'] as String,
  originalName: json['originalName'] as String,
  sku: json['sku'] as String,
  ean: json['ean'] as String,
  category: json['category'] as String,
  supplier: json['supplier'] as String,
  manufacturer: json['manufacturer'] as String,
  unit: json['unit'] as String,
  purchasePrice: (json['purchasePrice'] as num).toDouble(),
  vat: (json['vat'] as num).toDouble(),
  markup: (json['markup'] as num).toDouble(),
  isActive: json['isActive'] as bool? ?? true,
);

Map<String, dynamic> _$MaterialItemToJson(MaterialItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'originalName': instance.originalName,
      'sku': instance.sku,
      'ean': instance.ean,
      'category': instance.category,
      'supplier': instance.supplier,
      'manufacturer': instance.manufacturer,
      'unit': instance.unit,
      'purchasePrice': instance.purchasePrice,
      'vat': instance.vat,
      'markup': instance.markup,
      'isActive': instance.isActive,
    };
