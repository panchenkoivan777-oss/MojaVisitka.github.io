import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/catalog_provider.dart';
import 'material_edit_screen.dart';

class MaterialListScreen extends StatelessWidget {
  const MaterialListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Material Catalog'),
      ),
      body: Consumer<CatalogProvider>(
        builder: (context, catalog, child) {
          return ListView.builder(
            itemCount: catalog.materials.length,
            itemBuilder: (context, index) {
              final material = catalog.materials[index];
              return ListTile(
                title: Text(material.name),
                subtitle: Text('${material.category} - ${material.purchasePrice} ${material.unit}'),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => MaterialEditScreen(material: material),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const MaterialEditScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
