import 'package:dsw55184/app/app_routes_path.dart';
import 'package:dsw55184/data/models/note.dart';
import 'package:dsw55184/data/services/auth_service.dart';
import 'package:dsw55184/data/services/note_service.dart';
import 'package:dsw55184/data/services/shared_preferences_service.dart';
import 'package:dsw55184/view_models/app_note/form_note_viewmodel.dart';
import 'package:dsw55184/view_models/home/home_viewmodel.dart';
import 'package:dsw55184/view_models/login/login_viewmodel.dart';
import 'package:dsw55184/view_models/register/register_viewmodel.dart';
import 'package:dsw55184/views/add_note/form_note_view.dart';
import 'package:dsw55184/views/home/home_view.dart';
import 'package:dsw55184/views/login/login_view.dart';
import 'package:dsw55184/views/register/register_view.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

GoRouter createRouter() {
  return GoRouter(
    initialLocation: AppRoutesPath.login,
    redirect: (context, state) async {
      final serviceSharedPreferences = context.read<SharedPreferencesService>();
      final isLoggedIn = await serviceSharedPreferences.getLoginStatus();
      final protectPath = [
        AppRoutesPath.home,
        AppRoutesPath.addNote,
        AppRoutesPath.editNote,
      ];

      if (isLoggedIn &&
          (state.uri.path == AppRoutesPath.login ||
              state.uri.path == AppRoutesPath.register)) {
        return AppRoutesPath.home;
      }

      if (!isLoggedIn && protectPath.any(state.uri.path.startsWith)) {
        return AppRoutesPath.login;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutesPath.login,
        builder: (context, _) => ChangeNotifierProvider(
          create: (_) => LoginViewModel(context.read<AuthService>()),
          child: const LoginView(),
        ),
      ),
      GoRoute(
        path: AppRoutesPath.register,
        builder: (context, _) => ChangeNotifierProvider(
          create: (_) => RegisterViewModel(context.read<AuthService>()),
          child: const RegisterView(),
        ),
      ),
      ShellRoute(
        builder: (context, state, child) => MultiProvider(
          providers: [Provider(create: (_) => NoteService.instance)],
          child: child,
        ),

        routes: [
          GoRoute(
            path: AppRoutesPath.home,
            builder: (context, _) => ChangeNotifierProvider(
              create: (_) => HomeViewModel(
                context.read<NoteService>(),
                context.read<AuthService>(),
              ),
              child: const HomeView(),
            ),
          ),
          GoRoute(
            path: AppRoutesPath.addNote,
            builder: (context, _) => ChangeNotifierProvider(
              create: (_) => FormNoteViewModel(context.read<NoteService>()),
              child: const FormNoteView(),
            ),
          ),
          GoRoute(
            path: '${AppRoutesPath.editNote}/:id',
            builder: (context, state) {
              final note = state.extra! as Note;
              return ChangeNotifierProvider(
                create: (_) =>
                    FormNoteViewModel(context.read<NoteService>(), note: note),
                child: const FormNoteView(),
              );
            },
          ),
        ],
      ),
    ],
  );
}
