import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/catalog_provider.dart';
import 'labor_edit_screen.dart';

class LaborListScreen extends StatelessWidget {
  const LaborListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Labor Norms'),
      ),
      body: Consumer<CatalogProvider>(
        builder: (context, catalog, child) {
          return ListView.builder(
            itemCount: catalog.laborItems.length,
            itemBuilder: (context, index) {
              final labor = catalog.laborItems[index];
              return ListTile(
                title: Text(labor.name),
                subtitle: Text('${labor.category} - ${labor.timePerUnit} min / ${labor.unit}'),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => LaborEditScreen(labor: labor),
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
              builder: (context) => const LaborEditScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
