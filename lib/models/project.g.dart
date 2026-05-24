// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Project _$ProjectFromJson(Map<String, dynamic> json) => Project(
  id: json['id'] as String,
  name: json['name'] as String,
  clientName: json['clientName'] as String,
  clientPhone: json['clientPhone'] as String,
  clientEmail: json['clientEmail'] as String,
  objectAddress: json['objectAddress'] as String,
  deliveryAddress: json['deliveryAddress'] as String,
  status:
      $enumDecodeNullable(_$ProjectStatusEnumMap, json['status']) ??
      ProjectStatus.draft,
  notes: json['notes'] as String? ?? '',
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$ProjectToJson(Project instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'clientName': instance.clientName,
  'clientPhone': instance.clientPhone,
  'clientEmail': instance.clientEmail,
  'objectAddress': instance.objectAddress,
  'deliveryAddress': instance.deliveryAddress,
  'status': _$ProjectStatusEnumMap[instance.status]!,
  'notes': instance.notes,
  'createdAt': instance.createdAt.toIso8601String(),
};

const _$ProjectStatusEnumMap = {
  ProjectStatus.draft: 'draft',
  ProjectStatus.proposalCreated: 'proposalCreated',
  ProjectStatus.sentToClient: 'sentToClient',
  ProjectStatus.confirmedByClient: 'confirmedByClient',
  ProjectStatus.materialsPrepared: 'materialsPrepared',
  ProjectStatus.materialsOrdered: 'materialsOrdered',
  ProjectStatus.inProgress: 'inProgress',
  ProjectStatus.completed: 'completed',
  ProjectStatus.cancelled: 'cancelled',
};
