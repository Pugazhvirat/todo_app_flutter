import 'package:flutter/material.dart';

class AddTaskDialog extends StatelessWidget {
  const AddTaskDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Add Task"),
      content: const TextField(),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Add"))],
    );
  }
}
