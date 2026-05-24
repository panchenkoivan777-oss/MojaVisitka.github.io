import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../models/material.dart';
import '../../models/labor.dart';
import '../../models/estimate_item.dart';
import '../../models/room.dart';
import '../../models/settings.dart';
import '../../providers/catalog_provider.dart';
import '../../providers/project_provider.dart';
import '../../services/template_service.dart';
import '../../services/calculation_service.dart';

class AddPositionScreen extends StatefulWidget {
  final String projectId;
  final PositionTemplate template;

  const AddPositionScreen({
    super.key,
    required this.projectId,
    required this.template,
  });

  @override
  State<AddPositionScreen> createState() => _AddPositionScreenState();
}

class _AddPositionScreenState extends State<AddPositionScreen> {
  final _formKey = GlobalKey<FormState>();
  Room? _selectedRoom;
  SurfaceType? _selectedSurface;
  MaterialItem? _selectedMaterial;
  LaborItem? _selectedLabor;
  late TextEditingController _quantityController;
  late TextEditingController _titleController;

  @override
  void initState() {
    super.initState();
    _quantityController = TextEditingController(text: '1');
    _titleController = TextEditingController(text: widget.template.name);

    final projectProvider = Provider.of<ProjectProvider>(context, listen: false);
    final rooms = projectProvider.getRoomsForProject(widget.projectId);
    if (rooms.isNotEmpty) {
      _selectedRoom = rooms.first;
      _selectedSurface = _selectedRoom?.defaultSurfaceType;
    }

    final catalogProvider = Provider.of<CatalogProvider>(context, listen: false);
    if (widget.template.materialCategory.isNotEmpty) {
      final materials = catalogProvider.materials.where((m) => m.category == widget.template.materialCategory).toList();
      if (materials.isNotEmpty) {
        _selectedMaterial = materials.first;
      }
    }
    if (widget.template.laborCategory.isNotEmpty) {
      final labors = catalogProvider.laborItems.where((l) => l.category == widget.template.laborCategory).toList();
      if (labors.isNotEmpty) {
        _selectedLabor = labors.first;
      }
    } else {
      _selectedLabor = null;
    }
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final projectProvider = Provider.of<ProjectProvider>(context);
    final catalogProvider = Provider.of<CatalogProvider>(context);
    final rooms = projectProvider.getRoomsForProject(widget.projectId);
    final settings = AppSettings(); // Should ideally come from a SettingsProvider

    double quantity = double.tryParse(_quantityController.text) ?? 0;

    // Calculation Preview
    double materialCost = 0;
    if (_selectedMaterial != null) {
      materialCost = CalculationService.calculateMaterialClientPrice(_selectedMaterial!, settings);
    }

    double laborTime = 0;
    double laborRate = settings.defaultClientHourlyRate;
    if (_selectedLabor != null) {
      laborTime = _selectedLabor!.getTimeForSurface(_selectedSurface ?? SurfaceType.concrete);
      laborRate = _selectedLabor!.clientRate > 0 ? _selectedLabor!.clientRate : settings.defaultClientHourlyRate;
    }

    double totalMaterial = materialCost * quantity;
    double totalLaborTime = laborTime * quantity;
    double totalLaborCost = (totalLaborTime / 60) * laborRate;
    double netto = totalMaterial + totalLaborCost;
    double mwst = netto * (settings.defaultVat / 100);
    double brutto = netto + mwst;

    return Scaffold(
      appBar: AppBar(
        title: Text('Додати: ${widget.template.name}'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<Room>(
              value: _selectedRoom,
              decoration: const InputDecoration(labelText: 'Кімната'),
              items: rooms.map((room) => DropdownMenuItem(value: room, child: Text(room.name))).toList(),
              onChanged: (val) => setState(() {
                _selectedRoom = val;
                _selectedSurface = val?.defaultSurfaceType;
              }),
            ),
            DropdownButtonFormField<SurfaceType>(
              value: _selectedSurface,
              decoration: const InputDecoration(labelText: 'Тип поверхні'),
              items: SurfaceType.values.map((type) => DropdownMenuItem(value: type, child: Text(type.toString().split('.').last))).toList(),
              onChanged: (val) => setState(() => _selectedSurface = val),
            ),
            if (widget.template.materialCategory.isNotEmpty)
              DropdownButtonFormField<MaterialItem>(
                value: _selectedMaterial,
                decoration: const InputDecoration(labelText: 'Матеріал'),
                items: catalogProvider.materials
                    .where((m) => m.category == widget.template.materialCategory)
                    .map((m) => DropdownMenuItem(value: m, child: Text(m.name)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedMaterial = val),
              ),
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Назва позиції'),
            ),
            TextFormField(
              controller: _quantityController,
              decoration: InputDecoration(labelText: 'Кількість (${_selectedMaterial?.unit ?? widget.template.defaultUnit})'),
              keyboardType: TextInputType.number,
              onChanged: (val) => setState(() {}),
            ),
            const Divider(height: 32),
            const Text('Попередній розрахунок', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            _buildCalcRow('Час на од.', '${laborTime.toStringAsFixed(0)} хв'),
            _buildCalcRow('Загальний час', '${(totalLaborTime / 60).toStringAsFixed(1)} год'),
            _buildCalcRow('Матеріали', '${totalMaterial.toStringAsFixed(2)} €'),
            _buildCalcRow('Робота', '${totalLaborCost.toStringAsFixed(2)} €'),
            const Divider(),
            _buildCalcRow('Netto', '${netto.toStringAsFixed(2)} €', bold: true),
            _buildCalcRow('MwSt ${settings.defaultVat}%', '${mwst.toStringAsFixed(2)} €'),
            _buildCalcRow('Brutto', '${brutto.toStringAsFixed(2)} €', bold: true, large: true),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate() && _selectedRoom != null) {
                  final newItem = TemplateService.createFromTemplate(
                    roomId: _selectedRoom!.id,
                    title: _titleController.text,
                    material: _selectedMaterial,
                    labor: _selectedLabor,
                    quantity: quantity,
                    surfaceType: _selectedSurface ?? SurfaceType.concrete,
                    settings: settings,
                  );
                  projectProvider.addItemToRoom(newItem);
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Додати до проєкту'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalcRow(String label, String value, {bool bold = false, bool large = false}) {
    final style = TextStyle(
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      fontSize: large ? 18 : 14,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      ),
    );
  }
}
