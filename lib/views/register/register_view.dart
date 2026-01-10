import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/utils/my_icons.dart';
import 'package:dsw55184/utils/my_images.dart';
import 'package:dsw55184/utils/my_texts.dart';
import 'package:dsw55184/utils/navigation.dart';
import 'package:dsw55184/utils/validators.dart';
import 'package:dsw55184/widgets/buttons/custom_back_button.dart';
import 'package:dsw55184/widgets/buttons/custom_button.dart';
import 'package:dsw55184/widgets/clickable_text/clickable_text.dart';
import 'package:dsw55184/widgets/custom_input.dart';
import 'package:dsw55184/widgets/texts/header_text.dart';
import 'package:flutter/material.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool _showErrorFullName = false;
  bool _showErrorEmail = false;
  bool _showErrorPassword = false;
  bool _showErrorConfirmPassword = false;

  void _onSignUp() {
    setState(() {
      _showErrorFullName = false;
      _showErrorEmail = false;
      _showErrorPassword = false;
      _showErrorConfirmPassword = false;
    });

    final fullName = fullNameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    bool hasError = false;

    if (!isValidFullName(fullName)) {
      _showErrorFullName = true;
      hasError = true;
    }

    if (!isValidEmail(email)) {
      _showErrorEmail = true;
      hasError = true;
    }

    if (!isValidPassword(password)) {
      _showErrorPassword = true;
      hasError = true;
    }

    if (!isValidConfirmPassword(password, confirmPassword)) {
      _showErrorConfirmPassword = true;
      hasError = true;
    }


    if (hasError) {
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Invalid data"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    AppNavigator.navigateToHome(context);
  }

  void _handleOnPressBackButton() => AppNavigator.navigateToBack(context);

  void _handleOnTapClickableButton() => AppNavigator.navigateToLogin(context);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: MyColors.whiteColor,

        body: Stack(
          children: [
            SizedBox(
              child: SingleChildScrollView(
                // height: double.infinity,
                child: Column(
                  children: [
                    SizedBox(height: 20.0),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: CustomBackButton(
                        text: MyTexts.back,
                        onPress: _handleOnPressBackButton,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),

                      child: Form(
                        child: Column(
                          children: [
                            SizedBox(height: 101.0),
                            HeaderText(text: MyTexts.signUp),
                            SizedBox(height: 46.0),
                            CustomInput(
                              textLabel: MyTexts.fullNameInputPlaceholder,
                              controller: fullNameController,
                              prefixIcon: MyIcons.userLightIcon,
                              showError: _showErrorFullName,
                              errorText: _showErrorFullName
                                  ? MyTexts.fullNameMessageError
                                  : null,
                            ),
                            SizedBox(height: 40.0),
                            CustomInput(
                              textLabel: MyTexts.emailInputPlaceholder,
                              controller: emailController,
                              prefixIcon: MyIcons.emailIcon,
                              showError: _showErrorEmail,
                              errorText: _showErrorEmail
                                  ? MyTexts.emailMessageError
                                  : null,
                            ),
                            SizedBox(height: 40.0),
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
                            SizedBox(height: 40.0),
                            CustomInput(
                              textLabel: MyTexts.confirmPasswordInputPlaceholder,
                              controller: confirmPasswordController,
                              prefixIcon: MyIcons.passwordOutlineIcon,
                              suffixIcon: MyIcons.eyeIcon,
                              obscure: true,
                              showError: _showErrorConfirmPassword,
                              errorText: _showErrorConfirmPassword
                                  ? MyTexts.confirmMessageError
                                  : null,
                            ),
                            SizedBox(height: 80.0),
                            CustomButton(
                              title: MyTexts.signUp,
                              onPress: _onSignUp,
                            ),
                            SizedBox(height: 140.0),
                            ClickableText(
                              normalText: MyTexts.alreadyHaveAnAccount,
                              clickableText: MyTexts.signIn,
                              onTap: _handleOnTapClickableButton,
                            ),
                            SizedBox(height: 62),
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
              child: Image.asset(MyImages.double_elipse_corner),
            ),
          ],
        ),
      ),
    );
  }
}
