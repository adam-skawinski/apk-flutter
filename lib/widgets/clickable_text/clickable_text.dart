import 'package:dsw55184/utils/my_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';

class ClickableText extends StatelessWidget {
  final String normalText;
  final String clickableText;
  final VoidCallback onTap;

  const ClickableText({
    super.key,
    required this.normalText,
    required this.clickableText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: RichText(
        text: TextSpan(
          text: normalText,
          style: TextStyle(color: MyColors.purpleColor),
          children: <TextSpan>[
            TextSpan(
              text: clickableText,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: MyColors.purpleColor,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = onTap
              ,
            ),
          ],
        ),
      ),
    );
  }
}