import 'package:uuid/uuid.dart';
import '../models/material.dart';
import '../models/labor.dart';
import '../models/estimate_item.dart';
import '../models/settings.dart';
import 'calculation_service.dart';

enum PositionType {
  flushBox,
  socket,
  switchItem,
  cable,
  chase,
  luminaire,
  distributionBoard,
  materialOnly,
  laborOnly
}

class PositionTemplate {
  final PositionType type;
  final String name;
  final String materialCategory;
  final String laborCategory;
  final String defaultUnit;

  PositionTemplate({
    required this.type,
    required this.name,
    required this.materialCategory,
    required this.laborCategory,
    required this.defaultUnit,
  });
}

class TemplateService {
  static final List<PositionTemplate> templates = [
    PositionTemplate(
      type: PositionType.flushBox,
      name: 'Підрозетники',
      materialCategory: 'flush_mounted_boxes',
      laborCategory: 'install_flush_mount_box',
      defaultUnit: 'pcs',
    ),
    PositionTemplate(
      type: PositionType.socket,
      name: 'Розетки',
      materialCategory: 'sockets',
      laborCategory: 'install_socket',
      defaultUnit: 'pcs',
    ),
    PositionTemplate(
      type: PositionType.switchItem,
      name: 'Вимикачі',
      materialCategory: 'switches',
      laborCategory: 'install_switch',
      defaultUnit: 'pcs',
    ),
    PositionTemplate(
      type: PositionType.cable,
      name: 'Кабель',
      materialCategory: 'cable',
      laborCategory: 'lay_cable',
      defaultUnit: 'm',
    ),
    PositionTemplate(
      type: PositionType.chase,
      name: 'Штроба',
      materialCategory: '',
      laborCategory: 'chase_wall',
      defaultUnit: 'm',
    ),
    PositionTemplate(
      type: PositionType.luminaire,
      name: 'Світильники',
      materialCategory: 'luminaires',
      laborCategory: 'install_luminaire',
      defaultUnit: 'pcs',
    ),
    PositionTemplate(
      type: PositionType.distributionBoard,
      name: 'Щит / автоматика',
      materialCategory: 'distribution_boards',
      laborCategory: 'install_distribution_board',
      defaultUnit: 'pcs',
    ),
    PositionTemplate(
      type: PositionType.materialOnly,
      name: 'Тільки матеріал',
      materialCategory: '',
      laborCategory: '',
      defaultUnit: 'pcs',
    ),
    PositionTemplate(
      type: PositionType.laborOnly,
      name: 'Тільки робота',
      materialCategory: '',
      laborCategory: '',
      defaultUnit: 'h',
    ),
  ];

  static EstimateItem createFromTemplate({
    required String roomId,
    required String title,
    MaterialItem? material,
    LaborItem? labor,
    required double quantity,
    required SurfaceType surfaceType,
    required AppSettings settings,
  }) {
    double materialPurchasePrice = material?.purchasePrice ?? 0.0;
    double materialCost = 0.0;
    if (material != null) {
      materialCost = CalculationService.calculateMaterialClientPrice(material, settings);
    }

    double laborTime = 0.0;
    double laborRate = settings.defaultClientHourlyRate;
    double internalLaborRate = settings.internalHourlyRate;

    if (labor != null) {
      laborTime = labor.getTimeForSurface(surfaceType);
      laborRate = labor.clientRate > 0 ? labor.clientRate : settings.defaultClientHourlyRate;
      internalLaborRate = labor.internalRate > 0 ? labor.internalRate : settings.internalHourlyRate;
    }

    return EstimateItem(
      id: const Uuid().v4(),
      roomId: roomId,
      materialId: material?.id,
      laborId: labor?.id,
      title: title,
      quantity: quantity,
      unit: material?.unit ?? labor?.unit ?? 'pcs',
      materialPurchasePrice: materialPurchasePrice,
      materialCost: materialCost,
      laborTime: laborTime,
      laborRate: laborRate,
      internalLaborRate: internalLaborRate,
      surfaceType: surfaceType,
    );
  }
}
