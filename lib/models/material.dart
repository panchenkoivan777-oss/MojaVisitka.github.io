import 'package:json_annotation/json_annotation.dart';

part 'material.g.dart';

@JsonSerializable()
class MaterialItem {
  final String id;
  final String name;
  final String originalName;
  final String sku;
  final String ean;
  final String category;
  final String supplier;
  final String manufacturer;
  final String unit; // pcs, m, etc.
  final double purchasePrice;
  final double vat;
  final double markup;
  final bool isActive;

  MaterialItem({
    required this.id,
    required this.name,
    required this.originalName,
    required this.sku,
    required this.ean,
    required this.category,
    required this.supplier,
    required this.manufacturer,
    required this.unit,
    required this.purchasePrice,
    required this.vat,
    required this.markup,
    this.isActive = true,
  });

  factory MaterialItem.fromJson(Map<String, dynamic> json) => _$MaterialItemFromJson(json);
  Map<String, dynamic> toJson() => _$MaterialItemToJson(this);

  double get clientPrice => purchasePrice * (1 + markup / 100);
}
