import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DeleteConfirmDialog extends StatelessWidget {
  const DeleteConfirmDialog({super.key});

  static Future<bool> show(BuildContext context) async {
    return await showDialog<bool>(
      context: context,
      builder: (context) => const DeleteConfirmDialog(),
    ) ?? false;
  }
  @override
  Widget build(BuildContext context) {
return AlertDialog(
  title: const Text('usuń notatkę'),
  content: const Text('Czy chcesz unctuous notatkę?'),
  actions: [
    TextButton(onPressed: ()=>context.pop(false), child: Text("Anuluj")),
    TextButton(onPressed: ()=>context.pop(true),
        style: TextButton.styleFrom(foregroundColor: Colors.red),
        child: const Text('Usuń')),
  ],
);
  }
}
