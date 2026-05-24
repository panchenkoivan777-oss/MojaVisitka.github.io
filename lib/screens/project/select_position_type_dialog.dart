import 'package:flutter/material.dart';
import '../../services/template_service.dart';

class SelectPositionTypeDialog extends StatelessWidget {
  const SelectPositionTypeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Виберіть тип позиції'),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: TemplateService.templates.length,
          itemBuilder: (context, index) {
            final template = TemplateService.templates[index];
            return ListTile(
              title: Text(template.name),
              onTap: () {
                Navigator.of(context).pop(template);
              },
            );
          },
        ),
      ),
    );
  }
}
