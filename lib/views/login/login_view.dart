import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/utils/my_icons.dart';
import 'package:dsw55184/utils/my_images.dart';
import 'package:dsw55184/utils/my_texts.dart';
import 'package:dsw55184/views/home/home_view.dart';
import 'package:dsw55184/widgets/buttons/custom_button.dart';
import 'package:dsw55184/widgets/clickable_text/clickable_text.dart';
import 'package:dsw55184/widgets/custom_input.dart';
import 'package:dsw55184/widgets/texts/header_text.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../register/register_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final verticalSpaceForm = 40.0;

  void navigateToRegistered() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RegisterView()),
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
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                SizedBox(height: 62),
                Image.asset(MyImages.logo),
                SizedBox(height: 21),
                HeaderText(text: MyTexts.signIn),
                SizedBox(height: 46),
                CustomInput(
                  hint: MyTexts.emailOrUserNameInputPlaceholder,
                  controller: emailController,
                  prefixIcon: MyIcons.userLightIcon,
                ),
                SizedBox(height: verticalSpaceForm),
                CustomInput(
                  hint: MyTexts.passwordInputPlaceholder,
                  controller: passwordController,
                  prefixIcon: MyIcons.passwordOutlineIcon,
                  suffixIcon: MyIcons.eyeIcon,
                  obscure: true,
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
                  onPress: navigateToHome,
                ),
                Spacer(),
                ClickableText(
                  normalText: MyTexts.dontHaveAccount,
                  clickableText: MyTexts.signUp,
                  onTap: navigateToRegistered,
                ),
                SizedBox(height: 62),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
