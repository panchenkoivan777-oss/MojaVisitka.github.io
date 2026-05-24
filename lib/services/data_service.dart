import 'dart:convert';
import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import '../models/material.dart';
import '../models/project.dart';

class DataService {
  static String exportToJson({
    required List<MaterialItem> materials,
    required List<Project> projects,
  }) {
    final data = {
      'materials': materials.map((m) => m.toJson()).toList(),
      'projects': projects.map((p) => p.toJson()).toList(),
    };
    return jsonEncode(data);
  }

  static Future<String> exportPurchaseListToCsv(List<MaterialItem> materials) async {
    List<List<dynamic>> rows = [];
    rows.add(['SKU', 'Name', 'Manufacturer', 'Supplier', 'Quantity', 'Unit']);

    for (var m in materials) {
      rows.add([m.sku, m.name, m.manufacturer, m.supplier, 1, m.unit]);
    }

    return const ListToCsvConverter().convert(rows);
  }

  static Map<String, dynamic> importFromJson(String jsonString) {
    return jsonDecode(jsonString);
  }
}
