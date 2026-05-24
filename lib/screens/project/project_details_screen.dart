import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/project.dart';
import '../../models/settings.dart';
import '../../providers/project_provider.dart';
import '../../widgets/room_management.dart';
import 'select_position_type_dialog.dart';
import 'add_position_screen.dart';
import '../../services/template_service.dart';

class ProjectDetailsScreen extends StatelessWidget {
  final Project project;

  const ProjectDetailsScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProjectProvider>(context);
    final settings = AppSettings(); // Should come from SettingsProvider
    final summary = provider.getProjectSummary(project.id, settings);

    return Scaffold(
      appBar: AppBar(
        title: Text(project.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Додати позицію',
            onPressed: () async {
              final template = await showDialog<PositionTemplate>(
                context: context,
                builder: (context) => const SelectPositionTypeDialog(),
              );
              if (template != null && context.mounted) {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => AddPositionScreen(projectId: project.id, template: template),
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Client: ${project.clientName}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('Address: ${project.objectAddress}'),
              const Divider(),
              const Text('Rooms', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              RoomManagement(projectId: project.id),
              const Divider(height: 32),
              const Text('Estimate Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              _buildEstimateList(context, provider),
              const Divider(height: 32),
              _buildSummaryCard(summary, settings),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final template = await showDialog<PositionTemplate>(
            context: context,
            builder: (context) => const SelectPositionTypeDialog(),
          );
          if (template != null && context.mounted) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => AddPositionScreen(projectId: project.id, template: template),
              ),
            );
          }
        },
        label: const Text('Додати позицію'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEstimateList(BuildContext context, ProjectProvider provider) {
    final rooms = provider.getRoomsForProject(project.id);
    return Column(
      children: rooms.map((room) {
        final items = provider.getItemsForRoom(room.id);
        if (items.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(room.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue)),
            ),
            ...items.map((item) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text('${item.quantity} × ${item.title}'),
                    subtitle: Text('Час: ${(item.totalLaborTime / 60).toStringAsFixed(1)} год | Разом: ${item.totalNetto.toStringAsFixed(2)} €'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _confirmDelete(context, provider, room.id, item.id),
                        ),
                      ],
                    ),
                  ),
                )),
          ],
        );
      }).toList(),
    );
  }

  void _confirmDelete(BuildContext context, ProjectProvider provider, String roomId, String itemId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Видалити цю позицію з проєкту?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Скасувати')),
          TextButton(
            onPressed: () {
              provider.removeItem(roomId, itemId);
              Navigator.pop(context);
            },
            child: const Text('Видалити', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(Map<String, double> summary, AppSettings settings) {
    return Card(
      color: Colors.grey[100],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Підсумки проєкту', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _summaryRow('Матеріали:', summary['materials']!),
            _summaryRow('Робота:', summary['labor']!),
            _summaryRow('Дрібні матеріали:', summary['smallMaterials']!),
            _summaryRow('Доставка:', summary['delivery']!),
            const Divider(),
            _summaryRow('Netto:', summary['netto']!, bold: true),
            _summaryRow('MwSt ${settings.defaultVat}%:', summary['brutto']! - summary['netto']!),
            _summaryRow('Brutto:', summary['brutto']!, bold: true, large: true),
            const Divider(),
            _summaryRow('Собівартість:', summary['internalCost']!, color: Colors.grey),
            _summaryRow('Маржа:', summary['margin']!, color: Colors.green, bold: true),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String label, double value, {bool bold = false, bool large = false, Color? color}) {
    final style = TextStyle(
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      fontSize: large ? 18 : 14,
      color: color,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text('${value.toStringAsFixed(2)} €', style: style),
        ],
      ),
    );
  }
}
