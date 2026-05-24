import 'package:json_annotation/json_annotation.dart';

part 'daily_report.g.dart';

@JsonSerializable()
class DailyReport {
  final String id;
  final String projectId;
  final DateTime date;
  final String startTime;
  final String endTime;
  final List<String> workers;
  final List<String> completedTasks;
  final List<String> materialsUsed;
  final String notes;
  final String? clientSignaturePath;
  final DateTime? signedAt;

  DailyReport({
    required this.id,
    required this.projectId,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.workers,
    required this.completedTasks,
    required this.materialsUsed,
    this.notes = '',
    this.clientSignaturePath,
    this.signedAt,
  });

  factory DailyReport.fromJson(Map<String, dynamic> json) => _$DailyReportFromJson(json);
  Map<String, dynamic> toJson() => _$DailyReportToJson(this);
}
