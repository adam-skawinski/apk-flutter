import 'package:dsw55184/app/app_routes_path.dart';
import 'package:dsw55184/data/models/note.dart';
import 'package:dsw55184/utils/my_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class NoteItem extends StatelessWidget {
  final Note note;

  const NoteItem({
    required this.note,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final description = note.description.length > 100
        ? '${note.description.substring(0, 100)}...'
        : note.description;
    final lastModified = DateFormat(
      'dd.MM.yyy HH:mm',
    ).format(note.lastModified);

    return InkWell(
      onTap: () {
        context.go('${AppRoutesPath.editNote}/${note.id}', extra: note);
      },
      child: Container(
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
                      fontWeight: FontWeight.w400,
                      fontSize: 28,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    lastModified,
                    style: const TextStyle(
                      color: MyColors.gray,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
