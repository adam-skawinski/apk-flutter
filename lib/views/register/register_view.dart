import 'package:dsw55184/app/app_routes_path.dart';
import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/utils/my_icons.dart';
import 'package:dsw55184/utils/my_images.dart';
import 'package:dsw55184/utils/my_texts.dart';
import 'package:dsw55184/utils/validators/validators.dart';
import 'package:dsw55184/view_models/register/register_viewmodel.dart';
import 'package:dsw55184/widgets/buttons/custom_back_button.dart';
import 'package:dsw55184/widgets/buttons/custom_button.dart';
import 'package:dsw55184/widgets/clickable_text/clickable_text.dart';
import 'package:dsw55184/widgets/inputs/custom_input.dart';
import 'package:dsw55184/widgets/texts/header_text.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<RegisterViewModel>();
    return SafeArea(
      child: Scaffold(
        backgroundColor: MyColors.whiteColor,

        body: Stack(
          children: [
            SizedBox(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: CustomBackButton(
                        text: MyTexts.back,
                        onPress: () => context.go(AppRoutesPath.login),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),

                      child: Form(
                        key: viewModel.formKey,
                        child: Column(
                          children: [
                            const SizedBox(height: 101),
                            const HeaderText(text: MyTexts.signUp),
                            const SizedBox(height: 46),
                            CustomInput(
                              textLabel: MyTexts.fullNameInputPlaceholder,
                              controller: viewModel.fullNameController,
                              prefixIcon: MyIcons.userLightIcon,
                              validator: FormValidators.fullName,
                            ),
                            const SizedBox(height: 40),
                            CustomInput(
                              textLabel: MyTexts.emailInputPlaceholder,
                              controller: viewModel.emailController,
                              prefixIcon: MyIcons.emailIcon,
                              validator: FormValidators.email,
                            ),
                            const SizedBox(height: 40),
                            CustomInput(
                              textLabel: MyTexts.passwordInputPlaceholder,
                              controller: viewModel.passwordController,
                              prefixIcon: MyIcons.passwordOutlineIcon,
                              suffixIcon: MyIcons.eyeIcon,
                              obscure: true,
                              validator: FormValidators.password,
                            ),
                            const SizedBox(height: 40),
                            CustomInput(
                              textLabel:
                                  MyTexts.confirmPasswordInputPlaceholder,
                              controller: viewModel.confirmPasswordController,
                              prefixIcon: MyIcons.passwordOutlineIcon,
                              suffixIcon: MyIcons.eyeIcon,
                              obscure: true,
                              validator: (value) =>
                                  FormValidators.confirmPassword(
                                    value,
                                    viewModel.passwordController.text,
                                  ),
                            ),
                            const SizedBox(height: 80),
                            CustomButton(
                              title: MyTexts.signUp,
                              onPress: () async {
                                final success = await viewModel.singIn();
                                if (success) {
                                  context.go(AppRoutesPath.home);
                                }
                              },
                            ),
                            const SizedBox(height: 60),
                            ClickableText(
                              normalText: MyTexts.alreadyHaveAnAccount,
                              clickableText: MyTexts.signIn,
                              onTap: () => context.go(AppRoutesPath.login),
                            ),
                            const SizedBox(height: 62),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              child: Image.asset(MyImages.doubleElipseCorner),
            ),
          ],
        ),
      ),
    );
  }
}
