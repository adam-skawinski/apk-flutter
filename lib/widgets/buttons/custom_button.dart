import 'package:dsw55184/utils/my_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final bool isLoading;

  final String title;
  final VoidCallback onPress;
  final Color buttonColor;
  final Color textColor;
  final double height;
  final double borderRadius;
  final double fontSize;

  const CustomButton({
    required this.title,
    required this.onPress,
    super.key,
    this.isLoading = false,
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
        onPressed: isLoading ? null : onPress,
        style: ElevatedButton.styleFrom(
          fixedSize: Size(double.infinity, height),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          backgroundColor: buttonColor,
        ),
        child: isLoading
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: MyColors.purpleColor,
                ),
              )
            : Text(
                title,
                style: TextStyle(color: textColor, fontSize: fontSize),
              ),
      ),
    );
  }
}
