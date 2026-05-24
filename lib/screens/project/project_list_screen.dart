import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../models/project.dart';
import '../../providers/project_provider.dart';
import 'project_details_screen.dart';

class ProjectListScreen extends StatelessWidget {
  const ProjectListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Projects'),
      ),
      body: Consumer<ProjectProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            itemCount: provider.projects.length,
            itemBuilder: (context, index) {
              final project = provider.projects[index];
              return ListTile(
                title: Text(project.name),
                subtitle: Text(project.clientName),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => ProjectDetailsScreen(project: project),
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
          final newProject = Project(
            id: const Uuid().v4(),
            name: 'New Project',
            clientName: 'Client',
            clientPhone: '',
            clientEmail: '',
            objectAddress: '',
            deliveryAddress: '',
            createdAt: DateTime.now(),
          );
          Provider.of<ProjectProvider>(context, listen: false).addProject(newProject);
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => ProjectDetailsScreen(project: newProject),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
