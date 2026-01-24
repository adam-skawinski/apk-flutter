import 'package:dsw55184/app/app_routes_path.dart';
import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/utils/my_texts.dart';
import 'package:dsw55184/utils/validators/validators.dart';
import 'package:dsw55184/view_models/app_note/form_note_viewmodel.dart';
import 'package:dsw55184/widgets/buttons/custom_button.dart';
import 'package:dsw55184/widgets/inputs/custom_input.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class FormNoteView extends StatelessWidget {
  const FormNoteView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<FormNoteViewModel>();

    return Scaffold(
      backgroundColor: MyColors.whiteColor,
      appBar: AppBar(
        title: Text(
          viewModel.isEditingMode ? MyTexts.editNote : MyTexts.addNote,
        ),
        actions: [
          IconButton(
            onPressed: () => context.go(AppRoutesPath.home),
            icon: const Icon(Icons.arrow_back),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),

          child: Column(
            children: [
              Form(
                key: viewModel.formKey,
                child: Column(
                  children: [
                    CustomInput(
                      textLabel: MyTexts.titleInputPlaceholder,
                      controller: viewModel.titleController,
                      validator: FormValidators.titleNote,
                    ),
                    const SizedBox(height: 20),
                    CustomInput(
                      textLabel: MyTexts.descriptionInputPlaceholder,
                      controller: viewModel.descriptionController,
                      validator: FormValidators.descriptionNote,
                      maxLine: 40,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              CustomButton(
                title: viewModel.isEditingMode ? MyTexts.save : MyTexts.add,
                isLoading: viewModel.isSaving,
                onPress: () async {
                  final success = await viewModel.saveNote();
                  if (success) {
                    context.go(AppRoutesPath.home);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
