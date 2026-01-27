import 'package:dsw55184/app/app_routes_path.dart';
import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/utils/my_texts.dart';
import 'package:dsw55184/view_models/home/home_viewmodel.dart';
import 'package:dsw55184/widgets/app_bar/build_app_bar.dart';
import 'package:dsw55184/widgets/lists/notes_list.dart';
import 'package:dsw55184/widgets/loading_indicators/custom_loading_indicator.dart';
import 'package:dsw55184/widgets/note_item/empty_notes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<HomeViewModel>().loadNotes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();
    Widget bodyContent() {
      if (viewModel.isLoading) return const CustomLoadingIndicators();
      if (viewModel.error != null) {
        return const ScreenMessage(
          textMessage: MyTexts.errorFetchData,
        );
      }
      if (viewModel.notes.isEmpty) {
        return const ScreenMessage(
          textMessage: MyTexts.emptyNotes,
        );
      }
      return NotesList(
        notes: viewModel.notes,
        onDelete: (id) async {
          await viewModel.deleteNote(id);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.red,
              content: Center(
                child: Text(
                  MyTexts.deleted,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          );
        },
      );
    }

    return Scaffold(
      backgroundColor: MyColors.whiteColor,
      appBar: buildAppBar(
        onLogout: () async {
          await viewModel.logout();
          context.go(AppRoutesPath.login);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        child: bodyContent(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go(AppRoutesPath.addNote),
        backgroundColor: const Color.fromRGBO(240, 240, 240, 1),

        child: const Icon(Icons.add),
      ),
    );
  }
}
