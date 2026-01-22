import 'package:dsw55184/app/my_app.dart';
import 'package:dsw55184/data/services/auth_service.dart';
import 'package:dsw55184/data/services/note_service.dart';
import 'package:dsw55184/data/services/shared_preferences_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        Provider<NoteService>(create: (_) => NoteService.instance),
        Provider<AuthService>(
          create: (_) => AuthService(SharedPreferencesService()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
