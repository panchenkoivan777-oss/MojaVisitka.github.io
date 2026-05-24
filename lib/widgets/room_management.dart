import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/room.dart';
import '../providers/project_provider.dart';

class RoomManagement extends StatelessWidget {
  final String projectId;

  const RoomManagement({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProjectProvider>(
      builder: (context, provider, child) {
        final rooms = provider.getRoomsForProject(projectId);
        return Column(
          children: [
            ...rooms.map((room) => ListTile(
                  title: Text(room.name),
                  subtitle: Text('Surface: ${room.defaultSurfaceType.toString().split('.').last}'),
                )),
            ElevatedButton.icon(
              onPressed: () {
                final newRoom = Room(
                  id: const Uuid().v4(),
                  name: 'New Room',
                );
                provider.addRoom(projectId, newRoom);
              },
              icon: const Icon(Icons.add),
              label: const Text('Add Room'),
            ),
          ],
        );
      },
    );
  }
}
