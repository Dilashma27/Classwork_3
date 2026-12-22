import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class DeleteAlertDialogWidget extends StatelessWidget {
  const new({super.key,
    required this.studentName,
    required this.onDelete,
  });

  final String studentName;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Delete Student'),
      content: Text(
        'Are you sure you want to delete $studentName?',
      ),

      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),

        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            onDelete();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
          child: const Text('Delete'),
        ),
      ],
    );
  }
}