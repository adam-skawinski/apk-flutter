import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/utils/my_icons.dart';
import 'package:dsw55184/utils/my_images.dart';
import 'package:dsw55184/utils/my_texts.dart';
import 'package:dsw55184/utils/validators/validators.dart';
import 'package:dsw55184/views/login/login_viewmodel.dart';
import 'package:dsw55184/widgets/buttons/custom_button.dart';
import 'package:dsw55184/widgets/clickable_text/clickable_text.dart';
import 'package:dsw55184/widgets/custom_input.dart';
import 'package:dsw55184/widgets/texts/header_text.dart';
import 'package:flutter/material.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late final LoginViewModel _controller;
  final verticalSpaceForm = 40.0;

  @override
  void initState() {
    super.initState();
    _controller = LoginViewModel();
  }

  @override
  Widget build(BuildContext context) {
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
                    key: _controller.formKey,
                    child: Column(
                      children: [
                        const SizedBox(height: 62),
                        Image.asset(MyImages.logo),
                        const SizedBox(height: 21),
                        const HeaderText(text: MyTexts.signIn),
                        const SizedBox(height: 46),
                        CustomInput(
                          textLabel: MyTexts.emailOrUserNameInputPlaceholder,
                          controller: _controller.emailController,
                          prefixIcon: MyIcons.userLightIcon,
                          validator: (value) => FormValidators.fullNameOrEmail(
                            value,
                            _controller.validEmail,
                          ),
                        ),
                        SizedBox(height: verticalSpaceForm),
                        CustomInput(
                          textLabel: MyTexts.passwordInputPlaceholder,
                          controller: _controller.passwordController,
                          prefixIcon: MyIcons.passwordOutlineIcon,
                          suffixIcon: MyIcons.eyeIcon,
                          obscure: true,
                          validator: (value) => FormValidators.password(
                            value,
                            _controller.validPassword,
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
                    onPress: () => _controller.onSignInPressed(context),
                  ),
                  const SizedBox(height: 80),
                  ClickableText(
                    normalText: MyTexts.dontHaveAccount,
                    clickableText: MyTexts.signUp,
                    onTap: () => _controller.onRegisterPressed(context),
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
