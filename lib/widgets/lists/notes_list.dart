import 'package:dsw55184/data/models/note.dart';
import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/widgets/note_item/note_item.dart';
import 'package:flutter/material.dart';

class NotesList extends StatelessWidget {
  final List<Note> notes;
  final Future<void> Function(int id) onDelete;

  const NotesList({required this.notes, required this.onDelete, super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final note = notes[index];
        return Dismissible(
          key: ValueKey(note.id),
          background: Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Icon(
                Icons.delete,
                color: MyColors.whiteColor,
                size: 50,
              ),
            ),
          ),
          direction: DismissDirection.startToEnd,
          onDismissed: (_) => onDelete(note.id!),
          child: NoteItem(note: note),
        );
      },
    );
  }
}
