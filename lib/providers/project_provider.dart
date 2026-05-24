import 'package:flutter/material.dart';
import '../models/project.dart';
import '../models/room.dart';
import '../models/estimate_item.dart';
import '../models/settings.dart';

class ProjectProvider with ChangeNotifier {
  final List<Project> _projects = [];
  final Map<String, List<Room>> _projectRooms = {};
  final Map<String, List<EstimateItem>> _roomItems = {};

  List<Project> get projects => [..._projects];

  void addProject(Project project) {
    _projects.add(project);
    notifyListeners();
  }

  List<Room> getRoomsForProject(String projectId) => _projectRooms[projectId] ?? [];

  void addRoom(String projectId, Room room) {
    if (!_projectRooms.containsKey(projectId)) {
      _projectRooms[projectId] = [];
    }
    _projectRooms[projectId]!.add(room);
    notifyListeners();
  }

  List<EstimateItem> getItemsForRoom(String roomId) => _roomItems[roomId] ?? [];

  void addItemToRoom(EstimateItem item) {
    if (!_roomItems.containsKey(item.roomId)) {
      _roomItems[item.roomId] = [];
    }
    _roomItems[item.roomId]!.add(item);
    notifyListeners();
  }

  void updateItem(EstimateItem updatedItem) {
    if (_roomItems.containsKey(updatedItem.roomId)) {
      final index = _roomItems[updatedItem.roomId]!.indexWhere((item) => item.id == updatedItem.id);
      if (index >= 0) {
        _roomItems[updatedItem.roomId]![index] = updatedItem;
        notifyListeners();
      }
    }
  }

  void removeItem(String roomId, String itemId) {
    if (_roomItems.containsKey(roomId)) {
      _roomItems[roomId]!.removeWhere((item) => item.id == itemId);
      notifyListeners();
    }
  }

  Map<String, double> getProjectSummary(String projectId, AppSettings settings) {
    final rooms = getRoomsForProject(projectId);
    final allItems = rooms.expand((room) => getItemsForRoom(room.id)).toList();

    double materialsClient = allItems.fold(0, (sum, item) => sum + item.totalMaterialCost);
    double materialsPurchase = allItems.fold(0, (sum, item) => sum + item.totalMaterialPurchasePrice);
    double laborClient = allItems.fold(0, (sum, item) => sum + item.totalLaborCost);
    double laborInternal = allItems.fold(0, (sum, item) => sum + item.totalInternalLaborCost);

    double smallMaterials = materialsClient * (settings.smallMaterialsPercent / 100);
    double smallMaterialsPurchase = materialsPurchase * (settings.smallMaterialsPercent / 100);

    double totalNetto = materialsClient + laborClient + smallMaterials + settings.deliveryCost;
    double totalInternalCost = materialsPurchase + laborInternal + smallMaterialsPurchase + settings.deliveryCost;

    return {
      'materials': materialsClient,
      'labor': laborClient,
      'smallMaterials': smallMaterials,
      'delivery': settings.deliveryCost,
      'netto': totalNetto,
      'brutto': totalNetto * (1 + settings.defaultVat / 100),
      'internalCost': totalInternalCost,
      'margin': totalNetto - totalInternalCost,
    };
  }
}
