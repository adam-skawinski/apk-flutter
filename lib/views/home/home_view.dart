import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/views/home/home_viewmodel.dart';
import 'package:dsw55184/widgets/app_bar/build_app_bar.dart';
import 'package:dsw55184/widgets/lists/notes_list.dart';
import 'package:dsw55184/widgets/loading_indicators/custom_loading_indicator.dart';
import 'package:dsw55184/widgets/note_item/empty_notes.dart';
import 'package:flutter/material.dart';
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
      if (viewModel.notes.isEmpty) return const EmptyNotes();
      return NotesList(
        notes: viewModel.notes,
        onDelete: (id) async {
          await viewModel.onDeleteNotePressed(context, id);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.red,
              content: Center(
                child: Text(
                  'Deleted',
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
        onLogout: () => viewModel.onLogout(context),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        child: bodyContent(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => viewModel.onAddNotePressed(context),
        backgroundColor: const Color.fromRGBO(240, 240, 240, 1),

        child: const Icon(Icons.add),
      ),
    );
  }
}
