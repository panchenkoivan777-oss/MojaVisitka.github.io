import 'package:json_annotation/json_annotation.dart';

part 'project.g.dart';

enum ProjectStatus {
  draft,
  proposalCreated,
  sentToClient,
  confirmedByClient,
  materialsPrepared,
  materialsOrdered,
  inProgress,
  completed,
  cancelled
}

@JsonSerializable()
class Project {
  final String id;
  final String name;
  final String clientName;
  final String clientPhone;
  final String clientEmail;
  final String objectAddress;
  final String deliveryAddress;
  final ProjectStatus status;
  final String notes;
  final DateTime createdAt;

  Project({
    required this.id,
    required this.name,
    required this.clientName,
    required this.clientPhone,
    required this.clientEmail,
    required this.objectAddress,
    required this.deliveryAddress,
    this.status = ProjectStatus.draft,
    this.notes = '',
    required this.createdAt,
  });

  factory Project.fromJson(Map<String, dynamic> json) => _$ProjectFromJson(json);
  Map<String, dynamic> toJson() => _$ProjectToJson(this);
}
