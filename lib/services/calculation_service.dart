import '../models/material.dart';
import '../models/labor.dart';
import '../models/estimate_item.dart';
import '../models/settings.dart';

class CalculationService {
  static double calculateMaterialClientPrice(MaterialItem material, AppSettings settings) {
    double markup = material.markup > 0 ? material.markup : settings.defaultMaterialMarkup;
    return material.purchasePrice * (1 + markup / 100);
  }

  static double calculateLaborCost(double minutes, double hourlyRate) {
    return (minutes / 60) * hourlyRate;
  }

  static double calculateTotalNetto(List<EstimateItem> items, AppSettings settings) {
    double materials = items.fold(0, (sum, item) => sum + item.totalMaterialCost);
    double labor = items.fold(0, (sum, item) => sum + item.totalLaborCost);

    double smallMaterials = materials * (settings.smallMaterialsPercent / 100);

    return materials + labor + smallMaterials + settings.deliveryCost;
  }

  static double calculateTotalBrutto(double netto, double vat) {
    return netto * (1 + vat / 100);
  }
}
