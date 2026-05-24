import 'package:flutter/material.dart';
import '../models/material.dart';
import '../models/labor.dart';

class CatalogProvider with ChangeNotifier {
  final List<MaterialItem> _materials = [];

  List<MaterialItem> get materials => [..._materials];

  void addMaterial(MaterialItem material) {
    _materials.add(material);
    notifyListeners();
  }

  void updateMaterial(MaterialItem material) {
    final index = _materials.indexWhere((m) => m.id == material.id);
    if (index >= 0) {
      _materials[index] = material;
      notifyListeners();
    }
  }

  void deleteMaterial(String id) {
    _materials.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  final List<LaborItem> _laborItems = [];

  List<LaborItem> get laborItems => [..._laborItems];

  void addLaborItem(LaborItem labor) {
    _laborItems.add(labor);
    notifyListeners();
  }

  void updateLaborItem(LaborItem labor) {
    final index = _laborItems.indexWhere((l) => l.id == labor.id);
    if (index >= 0) {
      _laborItems[index] = labor;
      notifyListeners();
    }
  }

  void deleteLaborItem(String id) {
    _laborItems.removeWhere((l) => l.id == id);
    notifyListeners();
  }
}
