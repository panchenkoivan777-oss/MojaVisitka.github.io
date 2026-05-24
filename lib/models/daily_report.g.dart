// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyReport _$DailyReportFromJson(Map<String, dynamic> json) => DailyReport(
  id: json['id'] as String,
  projectId: json['projectId'] as String,
  date: DateTime.parse(json['date'] as String),
  startTime: json['startTime'] as String,
  endTime: json['endTime'] as String,
  workers: (json['workers'] as List<dynamic>).map((e) => e as String).toList(),
  completedTasks: (json['completedTasks'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  materialsUsed: (json['materialsUsed'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  notes: json['notes'] as String? ?? '',
  clientSignaturePath: json['clientSignaturePath'] as String?,
  signedAt: json['signedAt'] == null
      ? null
      : DateTime.parse(json['signedAt'] as String),
);

Map<String, dynamic> _$DailyReportToJson(DailyReport instance) =>
    <String, dynamic>{
      'id': instance.id,
      'projectId': instance.projectId,
      'date': instance.date.toIso8601String(),
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'workers': instance.workers,
      'completedTasks': instance.completedTasks,
      'materialsUsed': instance.materialsUsed,
      'notes': instance.notes,
      'clientSignaturePath': instance.clientSignaturePath,
      'signedAt': instance.signedAt?.toIso8601String(),
    };
