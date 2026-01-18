import 'package:dsw55184/app/my_app.dart';
import 'package:dsw55184/data/services/note_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    Provider<NoteService>(
      create: (_) => NoteService.instance,
      child: const MyApp(),
    ),
  );
}
