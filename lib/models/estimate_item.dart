import 'package:json_annotation/json_annotation.dart';
import 'material.dart';
import 'labor.dart';

part 'estimate_item.g.dart';

@JsonSerializable()
class EstimateItem {
  final String id;
  final String roomId;
  final String? materialId;
  final String? laborId;
  final String title;
  final double quantity;
  final String unit;
  final double materialPurchasePrice; // per unit
  final double materialCost; // client price per unit
  final double laborTime; // in minutes per unit
  final double laborRate; // client rate per hour
  final double internalLaborRate; // internal cost per hour
  final SurfaceType? surfaceType;

  EstimateItem({
    required this.id,
    required this.roomId,
    this.materialId,
    this.laborId,
    required this.title,
    required this.quantity,
    required this.unit,
    this.materialPurchasePrice = 0.0,
    required this.materialCost,
    required this.laborTime,
    required this.laborRate,
    this.internalLaborRate = 0.0,
    this.surfaceType,
  });

  factory EstimateItem.fromJson(Map<String, dynamic> json) => _$EstimateItemFromJson(json);
  Map<String, dynamic> toJson() => _$EstimateItemToJson(this);

  double get totalMaterialPurchasePrice => materialPurchasePrice * quantity;
  double get totalMaterialCost => materialCost * quantity;
  double get totalLaborTime => laborTime * quantity;
  double get totalLaborCost => (totalLaborTime / 60) * laborRate;
  double get totalInternalLaborCost => (totalLaborTime / 60) * internalLaborRate;
  double get totalNetto => totalMaterialCost + totalLaborCost;
  double get totalInternalCost => totalMaterialPurchasePrice + totalInternalLaborCost;
}
