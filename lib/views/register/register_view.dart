import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/utils/my_icons.dart';
import 'package:dsw55184/utils/my_images.dart';
import 'package:dsw55184/utils/my_texts.dart';
import 'package:dsw55184/utils/validators/validators.dart';
import 'package:dsw55184/views/register/register_viewmodel.dart';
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
  late final RegisterViewModel _controller;

  @override
  void initState() {
    super.initState();
    _controller = RegisterViewModel();
  }

  @override
  Widget build(BuildContext context) {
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
                        onPress: () => _controller.onBackButtonPressed(context),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),

                      child: Form(
                        key: _controller.formKey,
                        child: Column(
                          children: [
                            const SizedBox(height: 101),
                            const HeaderText(text: MyTexts.signUp),
                            const SizedBox(height: 46),
                            CustomInput(
                              textLabel: MyTexts.fullNameInputPlaceholder,
                              controller: _controller.fullNameController,
                              prefixIcon: MyIcons.userLightIcon,
                              validator: FormValidators.fullName,
                            ),
                            const SizedBox(height: 40),
                            CustomInput(
                              textLabel: MyTexts.emailInputPlaceholder,
                              controller: _controller.emailController,
                              prefixIcon: MyIcons.emailIcon,
                              validator: FormValidators.email,
                            ),
                            const SizedBox(height: 40),
                            CustomInput(
                              textLabel: MyTexts.passwordInputPlaceholder,
                              controller: _controller.passwordController,
                              prefixIcon: MyIcons.passwordOutlineIcon,
                              suffixIcon: MyIcons.eyeIcon,
                              obscure: true,
                              validator: FormValidators.password,
                            ),
                            const SizedBox(height: 40),
                            CustomInput(
                              textLabel:
                                  MyTexts.confirmPasswordInputPlaceholder,
                              controller: _controller.confirmPasswordController,
                              prefixIcon: MyIcons.passwordOutlineIcon,
                              suffixIcon: MyIcons.eyeIcon,
                              obscure: true,
                              validator: (value) =>
                                  FormValidators.confirmPassword(
                                    value,
                                    _controller.passwordController.text,
                                  ),
                            ),
                            const SizedBox(height: 80),
                            CustomButton(
                              title: MyTexts.signUp,
                              onPress: ()=>_controller.onSingUpPressed(context),
                            ),
                            const SizedBox(height: 60),
                            ClickableText(
                              normalText: MyTexts.alreadyHaveAnAccount,
                              clickableText: MyTexts.signIn,
                              onTap: ()=>_controller.onLoginPressed(context),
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
