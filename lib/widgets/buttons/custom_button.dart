import 'package:dsw55184/utils/my_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback onPress;
  final Color buttonColor;
  final Color textColor;
  final double height;
  final double borderRadius;
  final double fontSize;

  const CustomButton({
    super.key,
    required this.title,
    required this.onPress,
    this.buttonColor = MyColors.purpleButtonColor,
    this.textColor = MyColors.whiteColor,
    this.height = 50,
    this.borderRadius = 12,
    this.fontSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPress,
        style: ElevatedButton.styleFrom(
          fixedSize: Size(double.infinity, height),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          backgroundColor: buttonColor,
        ),
        child: Text(
          title,
          style: TextStyle(color: textColor, fontSize: fontSize),
        ),
      ),
    );
  }
}
