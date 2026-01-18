import 'package:dsw55184/app/app_routes_path.dart';
import 'package:dsw55184/data/models/note.dart';
import 'package:dsw55184/widgets/buttons/custom_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NoteItem extends StatelessWidget {
  final Note note;
  final VoidCallback onDelete;

  const NoteItem({
    required this.note,
    required this.onDelete,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final description = note.description.length > 100
        ? '${note.description.substring(0, 100)}...'
        : note.description;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color.fromRGBO(240, 240, 240, 1),
            Color.fromRGBO(250, 250, 250, 1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  note.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  note.lastModified.substring(0, 10),
                  style: const TextStyle(
                    color: Color.fromRGBO(100, 100, 100, 1),
                    fontSize: 14,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(fontSize: 20),
                ),
              ],
            ),
          ),
          Column(
            children: [
              CustomIconButton(
                icon: Icons.edit,
                onPressedButton: () {
                  context.go(
                    '${AppRoutesPath.editNote}/${note.id}',
                    extra: note,
                  );
                },
              ),
              CustomIconButton(
                icon: Icons.delete,
                onPressedButton: onDelete,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
