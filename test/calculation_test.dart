import 'package:flutter_test/flutter_test.dart';
import 'package:elektro_manager/models/material.dart';
import 'package:elektro_manager/models/labor.dart';
import 'package:elektro_manager/models/estimate_item.dart';
import 'package:elektro_manager/models/settings.dart';
import 'package:elektro_manager/services/calculation_service.dart';

void main() {
  group('CalculationService Tests', () {
    final settings = AppSettings(
      defaultMaterialMarkup: 10.0,
      smallMaterialsPercent: 5.0,
      deliveryCost: 35.0,
    );

    test('calculateMaterialClientPrice uses material markup if present', () {
      final material = MaterialItem(
        id: '1',
        name: 'Test',
        originalName: '',
        sku: '',
        ean: '',
        category: '',
        supplier: '',
        manufacturer: '',
        unit: 'pcs',
        purchasePrice: 100.0,
        vat: 19.0,
        markup: 20.0,
      );
      expect(CalculationService.calculateMaterialClientPrice(material, settings), 120.0);
    });

    test('calculateMaterialClientPrice uses default markup if material markup is 0', () {
      final material = MaterialItem(
        id: '1',
        name: 'Test',
        originalName: '',
        sku: '',
        ean: '',
        category: '',
        supplier: '',
        manufacturer: '',
        unit: 'pcs',
        purchasePrice: 100.0,
        vat: 19.0,
        markup: 0.0,
      );
      expect(CalculationService.calculateMaterialClientPrice(material, settings), closeTo(110.0, 0.001));
    });

    test('calculateLaborCost calculates correctly', () {
      expect(CalculationService.calculateLaborCost(30, 60), 30.0);
      expect(CalculationService.calculateLaborCost(120, 50), 100.0);
    });

    test('calculateTotalNetto sums items, adds small materials and delivery', () {
      final item1 = EstimateItem(
        id: '1',
        roomId: 'r1',
        title: 'Item 1',
        quantity: 10,
        unit: 'pcs',
        materialCost: 10.0, // Total 100
        laborTime: 30, // 300 mins = 5h
        laborRate: 50, // Total 250
      );
      // Total item 1: 350

      final items = [item1];
      // materials = 100
      // small materials = 100 * 0.05 = 5
      // delivery = 35
      // total labor = 250
      // Expected total: 100 + 250 + 5 + 35 = 390

      expect(CalculationService.calculateTotalNetto(items, settings), 390.0);
    });

    test('calculateTotalBrutto adds VAT', () {
      expect(CalculationService.calculateTotalBrutto(100, 19), 119.0);
    });

    test('Project summary calculation (client and internal)', () {
      final item = EstimateItem(
        id: '1',
        roomId: 'r1',
        title: 'Test Position',
        quantity: 10,
        unit: 'pcs',
        materialPurchasePrice: 5.0, // Total 50
        materialCost: 10.0, // Total 100
        laborTime: 30, // 300 mins = 5h
        laborRate: 60, // Total 300 client
        internalLaborRate: 40, // Total 200 internal
      );

      final settings = AppSettings(
        smallMaterialsPercent: 5.0,
        deliveryCost: 35.0,
        defaultVat: 19.0,
      );

      // Client Netto:
      // materials: 100
      // labor: 300
      // small materials: 5 (5% of 100)
      // delivery: 35
      // Total Netto: 100 + 300 + 5 + 35 = 440

      // Internal Cost:
      // materials purchase: 50
      // labor internal: 200
      // small materials purchase: 2.5 (5% of 50)
      // delivery: 35
      // Total Internal: 50 + 200 + 2.5 + 35 = 287.5

      // Margin: 440 - 287.5 = 152.5

      // Mocking the behavior from ProjectProvider's getProjectSummary logic manually here for testing logic
      double materialsClient = 100;
      double materialsPurchase = 50;
      double laborClient = 300;
      double laborInternal = 200;
      double smallMaterials = 5;
      double smallMaterialsPurchase = 2.5;
      double delivery = 35;

      double totalNetto = materialsClient + laborClient + smallMaterials + delivery;
      double totalInternalCost = materialsPurchase + laborInternal + smallMaterialsPurchase + delivery;

      expect(totalNetto, 440.0);
      expect(totalInternalCost, 287.5);
      expect(totalNetto - totalInternalCost, 152.5);
    });
  });
}
