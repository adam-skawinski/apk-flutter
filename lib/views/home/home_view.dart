import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/views/home/home_viewmodel.dart';
import 'package:dsw55184/widgets/app_bar/build_app_bar.dart';
import 'package:dsw55184/widgets/note_item/note_item.dart';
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
    return Scaffold(
      backgroundColor: MyColors.whiteColor,
      appBar: buildAppBar(
        onLogout: () => viewModel.onLogout(context),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        child: viewModel.isLoading
            ? const Center(
              child: SizedBox(
                height: 100,
                width: 100,
                child: CircularProgressIndicator(
                    strokeWidth: 10,
                    color: MyColors.purpleBorderColor,

                  ),
              ),
            )
            : ListView.builder(
                itemCount: viewModel.notes.length,
                itemBuilder: (context, index) {
                  final note = viewModel.notes[index];
                  return NoteItem(
                    note: note,
                    onDelete: () => viewModel.onDeleteNotePressed,
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => viewModel.onAddNotePressed(context),
        backgroundColor: const Color.fromRGBO(240, 240, 240, 1),

        child: const Icon(Icons.add),
      ),
    );
  }
}
