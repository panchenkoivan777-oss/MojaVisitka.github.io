import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../models/material.dart';
import '../../providers/catalog_provider.dart';

class MaterialEditScreen extends StatefulWidget {
  final MaterialItem? material;

  const MaterialEditScreen({super.key, this.material});

  @override
  State<MaterialEditScreen> createState() => _MaterialEditScreenState();
}

class _MaterialEditScreenState extends State<MaterialEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _originalNameController;
  late TextEditingController _skuController;
  late TextEditingController _eanController;
  late TextEditingController _categoryController;
  late TextEditingController _supplierController;
  late TextEditingController _manufacturerController;
  late TextEditingController _unitController;
  late TextEditingController _priceController;
  late TextEditingController _vatController;
  late TextEditingController _markupController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.material?.name ?? '');
    _originalNameController = TextEditingController(text: widget.material?.originalName ?? '');
    _skuController = TextEditingController(text: widget.material?.sku ?? '');
    _eanController = TextEditingController(text: widget.material?.ean ?? '');
    _categoryController = TextEditingController(text: widget.material?.category ?? '');
    _supplierController = TextEditingController(text: widget.material?.supplier ?? '');
    _manufacturerController = TextEditingController(text: widget.material?.manufacturer ?? '');
    _unitController = TextEditingController(text: widget.material?.unit ?? 'pcs');
    _priceController = TextEditingController(text: widget.material?.purchasePrice.toString() ?? '0.0');
    _vatController = TextEditingController(text: widget.material?.vat.toString() ?? '19.0');
    _markupController = TextEditingController(text: widget.material?.markup.toString() ?? '10.0');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _originalNameController.dispose();
    _skuController.dispose();
    _eanController.dispose();
    _categoryController.dispose();
    _supplierController.dispose();
    _manufacturerController.dispose();
    _unitController.dispose();
    _priceController.dispose();
    _vatController.dispose();
    _markupController.dispose();
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      final material = MaterialItem(
        id: widget.material?.id ?? const Uuid().v4(),
        name: _nameController.text,
        originalName: _originalNameController.text,
        sku: _skuController.text,
        ean: _eanController.text,
        category: _categoryController.text,
        supplier: _supplierController.text,
        manufacturer: _manufacturerController.text,
        unit: _unitController.text,
        purchasePrice: double.tryParse(_priceController.text) ?? 0.0,
        vat: double.tryParse(_vatController.text) ?? 19.0,
        markup: double.tryParse(_markupController.text) ?? 10.0,
        isActive: widget.material?.isActive ?? true,
      );

      if (widget.material == null) {
        Provider.of<CatalogProvider>(context, listen: false).addMaterial(material);
      } else {
        Provider.of<CatalogProvider>(context, listen: false).updateMaterial(material);
      }

      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.material == null ? 'Add Material' : 'Edit Material'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveForm,
          ),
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
                controller: _originalNameController,
                decoration: const InputDecoration(labelText: 'Original Name'),
              ),
              TextFormField(
                controller: _skuController,
                decoration: const InputDecoration(labelText: 'SKU / Article Number'),
              ),
              TextFormField(
                controller: _eanController,
                decoration: const InputDecoration(labelText: 'EAN / Barcode'),
              ),
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(labelText: 'Category'),
              ),
              TextFormField(
                controller: _supplierController,
                decoration: const InputDecoration(labelText: 'Supplier'),
              ),
              TextFormField(
                controller: _manufacturerController,
                decoration: const InputDecoration(labelText: 'Manufacturer'),
              ),
              TextFormField(
                controller: _unitController,
                decoration: const InputDecoration(labelText: 'Unit (pcs, m, etc.)'),
              ),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(labelText: 'Purchase Price Netto'),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: _vatController,
                decoration: const InputDecoration(labelText: 'VAT %'),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: _markupController,
                decoration: const InputDecoration(labelText: 'Markup %'),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
