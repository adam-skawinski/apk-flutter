import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/utils/my_icons.dart';
import 'package:dsw55184/utils/my_texts.dart';
import 'package:dsw55184/views/home/home_view.dart';
import 'package:dsw55184/views/login/login_view.dart';
import 'package:dsw55184/widgets/buttons/custom_back_button.dart';
import 'package:dsw55184/widgets/buttons/custom_button.dart';
import 'package:dsw55184/widgets/clickable_text/clickable_text.dart';
import 'package:dsw55184/widgets/custom_input.dart';
import 'package:dsw55184/widgets/texts/header_text.dart';
import 'package:flutter/gestures.dart';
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

  void onPressBackButton() {
    Navigator.pop(context);
  }

  void navigateToLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoginView()),
    );
  }

  void navigateToHome() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => HomeView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: MyColors.whiteColor,

        body: SizedBox(
          height: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                SizedBox(height: 20.0),
                CustomBackButton(
                  text: MyTexts.back,
                  onPress: onPressBackButton,
                ),

                SizedBox(height: 101.0),
                HeaderText(text: MyTexts.signUp),
                SizedBox(height: 46.0),
                CustomInput(
                  hint: MyTexts.fullNameInputPlaceholder,
                  controller: fullNameController,
                  prefixIcon: MyIcons.userLightIcon,
                ),
                SizedBox(height: 40.0),
                CustomInput(
                  hint: MyTexts.emailInputPlaceholder,
                  controller: emailController,
                  prefixIcon: MyIcons.emailIcon,
                ),
                SizedBox(height: 40.0),
                CustomInput(
                  hint: MyTexts.passwordInputPlaceholder,
                  controller: passwordController,
                  prefixIcon: MyIcons.passwordOutlineIcon,
                  suffixIcon: MyIcons.eyeIcon,
                  obscure: true,
                ),
                SizedBox(height: 40.0),
                CustomInput(
                  hint: MyTexts.confirmPasswordInputPlaceholder,
                  controller: confirmPasswordController,
                  prefixIcon: MyIcons.passwordOutlineIcon,
                  suffixIcon: MyIcons.eyeIcon,
                  obscure: true,
                ),
                SizedBox(height: 80.0),
                CustomButton(title: MyTexts.signUp, onPress: navigateToHome),
                Spacer(),
                ClickableText(normalText: MyTexts.alreadyHaveAnAccount, clickableText: MyTexts.signIn, onTap: navigateToLogin),
                SizedBox(height: 62),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
