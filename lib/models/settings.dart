import 'package:json_annotation/json_annotation.dart';

part 'settings.g.dart';

@JsonSerializable()
class AppSettings {
  final double defaultClientHourlyRate;
  final double internalHourlyRate;
  final double contractorHourlyRate;
  final double assistantHourlyRate;
  final double masterHourlyRate;
  final double defaultVat;
  final double defaultMaterialMarkup;
  final double smallMaterialsPercent;
  final double deliveryCost;
  final String currency;

  AppSettings({
    this.defaultClientHourlyRate = 55.0,
    this.internalHourlyRate = 35.0,
    this.contractorHourlyRate = 45.0,
    this.assistantHourlyRate = 25.0,
    this.masterHourlyRate = 65.0,
    this.defaultVat = 19.0,
    this.defaultMaterialMarkup = 10.0,
    this.smallMaterialsPercent = 5.0,
    this.deliveryCost = 35.0,
    this.currency = 'EUR',
  });

  factory AppSettings.fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);
  Map<String, dynamic> toJson() => _$AppSettingsToJson(this);
}
