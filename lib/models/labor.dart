import 'package:json_annotation/json_annotation.dart';

part 'labor.g.dart';

enum SurfaceType {
  drywall,
  brick,
  aeratedConcrete,
  concrete,
  stone,
  custom
}

@JsonSerializable()
class LaborItem {
  final String id;
  final String name;
  final String category;
  final String unit; // pcs, m, h, fixed
  final String role; // electrician, assistant, master, contractor
  final double timePerUnit; // in minutes
  final Map<SurfaceType, double>? surfaceTimeFactors; // time in minutes per surface type
  final double clientRate; // per hour
  final double internalRate; // per hour
  final double contractorRate; // per hour

  LaborItem({
    required this.id,
    required this.name,
    required this.category,
    required this.unit,
    required this.role,
    required this.timePerUnit,
    this.surfaceTimeFactors,
    required this.clientRate,
    required this.internalRate,
    required this.contractorRate,
  });

  factory LaborItem.fromJson(Map<String, dynamic> json) => _$LaborItemFromJson(json);
  Map<String, dynamic> toJson() => _$LaborItemToJson(this);

  double getTimeForSurface(SurfaceType surface) {
    if (surfaceTimeFactors != null && surfaceTimeFactors!.containsKey(surface)) {
      return surfaceTimeFactors![surface]!;
    }
    return timePerUnit;
  }
}
