import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../models/labor.dart';
import '../../providers/catalog_provider.dart';

class LaborEditScreen extends StatefulWidget {
  final LaborItem? labor;

  const LaborEditScreen({super.key, this.labor});

  @override
  State<LaborEditScreen> createState() => _LaborEditScreenState();
}

class _LaborEditScreenState extends State<LaborEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _categoryController;
  late TextEditingController _unitController;
  late TextEditingController _roleController;
  late TextEditingController _timeController;
  late TextEditingController _clientRateController;
  late TextEditingController _internalRateController;
  late TextEditingController _contractorRateController;

  Map<SurfaceType, TextEditingController> _surfaceControllers = {};

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.labor?.name ?? '');
    _categoryController = TextEditingController(text: widget.labor?.category ?? '');
    _unitController = TextEditingController(text: widget.labor?.unit ?? 'pcs');
    _roleController = TextEditingController(text: widget.labor?.role ?? 'electrician');
    _timeController = TextEditingController(text: widget.labor?.timePerUnit.toString() ?? '15');
    _clientRateController = TextEditingController(text: widget.labor?.clientRate.toString() ?? '55');
    _internalRateController = TextEditingController(text: widget.labor?.internalRate.toString() ?? '35');
    _contractorRateController = TextEditingController(text: widget.labor?.contractorRate.toString() ?? '45');

    for (var type in SurfaceType.values) {
      _surfaceControllers[type] = TextEditingController(
        text: widget.labor?.surfaceTimeFactors?[type]?.toString() ?? '',
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _unitController.dispose();
    _roleController.dispose();
    _timeController.dispose();
    _clientRateController.dispose();
    _internalRateController.dispose();
    _contractorRateController.dispose();
    _surfaceControllers.forEach((_, controller) => controller.dispose());
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      Map<SurfaceType, double> surfaceFactors = {};
      _surfaceControllers.forEach((type, controller) {
        if (controller.text.isNotEmpty) {
          surfaceFactors[type] = double.tryParse(controller.text) ?? 0.0;
        }
      });

      final labor = LaborItem(
        id: widget.labor?.id ?? const Uuid().v4(),
        name: _nameController.text,
        category: _categoryController.text,
        unit: _unitController.text,
        role: _roleController.text,
        timePerUnit: double.tryParse(_timeController.text) ?? 0.0,
        surfaceTimeFactors: surfaceFactors.isEmpty ? null : surfaceFactors,
        clientRate: double.tryParse(_clientRateController.text) ?? 0.0,
        internalRate: double.tryParse(_internalRateController.text) ?? 0.0,
        contractorRate: double.tryParse(_contractorRateController.text) ?? 0.0,
      );

      if (widget.labor == null) {
        Provider.of<CatalogProvider>(context, listen: false).addLaborItem(labor);
      } else {
        Provider.of<CatalogProvider>(context, listen: false).updateLaborItem(labor);
      }

      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.labor == null ? 'Add Labor Norm' : 'Edit Labor Norm'),
        actions: [
          IconButton(icon: const Icon(Icons.save), onPressed: _saveForm),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) => value!.isEmpty ? 'Please enter a name' : null,
              ),
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(labelText: 'Category'),
              ),
              TextFormField(
                controller: _unitController,
                decoration: const InputDecoration(labelText: 'Unit (pcs, m, h, fixed)'),
              ),
              TextFormField(
                controller: _roleController,
                decoration: const InputDecoration(labelText: 'Role (electrician, master, etc.)'),
              ),
              TextFormField(
                controller: _timeController,
                decoration: const InputDecoration(labelText: 'Base Time (minutes per unit)'),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: _clientRateController,
                decoration: const InputDecoration(labelText: 'Client Rate (€/h)'),
                keyboardType: TextInputType.number,
              ),
              const Divider(),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text('Time by Surface Type (optional, in minutes)', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              ...SurfaceType.values.map((type) {
                return TextFormField(
                  controller: _surfaceControllers[type],
                  decoration: InputDecoration(labelText: type.toString().split('.').last),
                  keyboardType: TextInputType.number,
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
