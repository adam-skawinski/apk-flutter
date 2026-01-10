import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/utils/my_icons.dart';
import 'package:dsw55184/utils/my_images.dart';
import 'package:dsw55184/utils/my_texts.dart';
import 'package:dsw55184/utils/navigation.dart';
import 'package:dsw55184/widgets/buttons/custom_button.dart';
import 'package:dsw55184/widgets/clickable_text/clickable_text.dart';
import 'package:dsw55184/widgets/custom_input.dart';
import 'package:dsw55184/widgets/texts/header_text.dart';
import 'package:flutter/material.dart';
import 'package:dsw55184/utils/validators.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final verticalSpaceForm = 40.0;

  // TODO: Only for debug/dev mode and tests valid
  static const String validEmail = "example@example.com";
  static const String validPassword = "VeryStrongPassword";

  bool _showErrorEmail = false;
  bool _showErrorPassword = false;

  void _onSignIn() {
    setState(() {
      _showErrorEmail = false;
      _showErrorPassword = false;
    });
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    if (!isValidEmail(email)) {
      setState(() {
        _showErrorEmail = true;
      });
      return;
    }
    if (email != validEmail || password != validPassword) {
      setState(() {
        _showErrorEmail = true;
        _showErrorPassword = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(MyTexts.invalidValues),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    AppNavigator.navigateToHome(context);
  }

  void _handlerOnTapClickableText() => AppNavigator.navigateToRegister(context);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: MyColors.whiteColor,
        body: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 62),
                  Image.asset(MyImages.logo),
                  SizedBox(height: 21),
                  HeaderText(text: MyTexts.signIn),
                  SizedBox(height: 46),
                  CustomInput(
                    textLabel: MyTexts.emailOrUserNameInputPlaceholder,
                    controller: emailController,
                    prefixIcon: MyIcons.userLightIcon,
                    showError: _showErrorEmail,
                    errorText: _showErrorEmail ? MyTexts.emailMessageError : null,
                  ),
                  SizedBox(height: verticalSpaceForm),
                  CustomInput(
                    textLabel: MyTexts.passwordInputPlaceholder,
                    controller: passwordController,
                    prefixIcon: MyIcons.passwordOutlineIcon,
                    suffixIcon: MyIcons.eyeIcon,
                    obscure: true,
                    showError: _showErrorPassword,
                    errorText: _showErrorPassword
                        ? MyTexts.passwordMessageError
                        : null,
                  ),
                  SizedBox(height: verticalSpaceForm),
                  Align(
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
                    onPress: _onSignIn,
                  ),
                  SizedBox(height: 270.0),
                  ClickableText(
                    normalText: MyTexts.dontHaveAccount,
                    clickableText: MyTexts.signUp,
                    onTap: _handlerOnTapClickableText,
                  ),
                  SizedBox(height: 62),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
