import 'package:dsw55184/app/app_routes_path.dart';
import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/utils/my_icons.dart';
import 'package:dsw55184/utils/my_images.dart';
import 'package:dsw55184/utils/my_texts.dart';
import 'package:dsw55184/utils/validators/validators.dart';
import 'package:dsw55184/view_models/login/login_viewmodel.dart';
import 'package:dsw55184/widgets/buttons/custom_button.dart';
import 'package:dsw55184/widgets/clickable_text/clickable_text.dart';
import 'package:dsw55184/widgets/inputs/custom_input.dart';
import 'package:dsw55184/widgets/texts/header_text.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  double get verticalSpaceForm => 40;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<LoginViewModel>();
    return SafeArea(
      child: Scaffold(
        backgroundColor: MyColors.whiteColor,
        body: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Form(
                    key: viewModel.formKey,
                    child: Column(
                      children: [
                        const SizedBox(height: 62),
                        Image.asset(MyImages.logo),
                        const SizedBox(height: 21),
                        const HeaderText(text: MyTexts.signIn),
                        const SizedBox(height: 46),
                        CustomInput(
                          textLabel: MyTexts.emailOrUserNameInputPlaceholder,
                          controller: viewModel.emailController,
                          prefixIcon: MyIcons.userLightIcon,
                          validator: (value) => FormValidators.fullNameOrEmail(
                            value,
                            viewModel.validEmail,
                          ),
                        ),
                        SizedBox(height: verticalSpaceForm),
                        CustomInput(
                          textLabel: MyTexts.passwordInputPlaceholder,
                          controller: viewModel.passwordController,
                          prefixIcon: MyIcons.passwordOutlineIcon,
                          suffixIcon: MyIcons.eyeIcon,
                          obscure: true,
                          validator: (value) => FormValidators.password(
                            value,
                            viewModel.validPassword,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: verticalSpaceForm),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      MyTexts.forgetPassword,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: MyColors.purpleColor,
                      ),
                    ),
                  ),
                  SizedBox(height: verticalSpaceForm),
                  CustomButton(
                    title: MyTexts.signIn,
                    borderRadius: 15,
                    onPress: () async {
                      final success = await viewModel.onSignInPressed();
                      if (success) {
                        context.go(AppRoutesPath.home);
                      }
                    },
                  ),
                  const SizedBox(height: 80),
                  ClickableText(
                    normalText: MyTexts.dontHaveAccount,
                    clickableText: MyTexts.signUp,
                    onTap: () => context.go(AppRoutesPath.register),
                  ),
                  const SizedBox(height: 62),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
