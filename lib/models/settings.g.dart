// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => AppSettings(
  defaultClientHourlyRate:
      (json['defaultClientHourlyRate'] as num?)?.toDouble() ?? 55.0,
  internalHourlyRate: (json['internalHourlyRate'] as num?)?.toDouble() ?? 35.0,
  contractorHourlyRate:
      (json['contractorHourlyRate'] as num?)?.toDouble() ?? 45.0,
  assistantHourlyRate:
      (json['assistantHourlyRate'] as num?)?.toDouble() ?? 25.0,
  masterHourlyRate: (json['masterHourlyRate'] as num?)?.toDouble() ?? 65.0,
  defaultVat: (json['defaultVat'] as num?)?.toDouble() ?? 19.0,
  defaultMaterialMarkup:
      (json['defaultMaterialMarkup'] as num?)?.toDouble() ?? 10.0,
  smallMaterialsPercent:
      (json['smallMaterialsPercent'] as num?)?.toDouble() ?? 5.0,
  deliveryCost: (json['deliveryCost'] as num?)?.toDouble() ?? 35.0,
  currency: json['currency'] as String? ?? 'EUR',
);

Map<String, dynamic> _$AppSettingsToJson(AppSettings instance) =>
    <String, dynamic>{
      'defaultClientHourlyRate': instance.defaultClientHourlyRate,
      'internalHourlyRate': instance.internalHourlyRate,
      'contractorHourlyRate': instance.contractorHourlyRate,
      'assistantHourlyRate': instance.assistantHourlyRate,
      'masterHourlyRate': instance.masterHourlyRate,
      'defaultVat': instance.defaultVat,
      'defaultMaterialMarkup': instance.defaultMaterialMarkup,
      'smallMaterialsPercent': instance.smallMaterialsPercent,
      'deliveryCost': instance.deliveryCost,
      'currency': instance.currency,
    };
