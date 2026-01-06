import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/widgets/buttons/custom_back_button.dart';
import 'package:dsw55184/widgets/texts/header_text.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget{
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      backgroundColor: MyColors.whiteColor,
      body: SizedBox(
        height: double.infinity,

        child:Column(
          children: [
            CustomBackButton(text: "Back", onPress: () => Navigator.pop(context)),
            HeaderText(text: "Home")
          ],
        ),// change it
      ),

    ));
  }
}