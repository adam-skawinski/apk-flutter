import 'package:dsw55184/utils/my_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';

class ClickableText extends StatelessWidget {
  final String normalText;
  final String clickableText;
  final VoidCallback onTap;

  const ClickableText({
    required this.normalText,
    required this.clickableText,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      child: RichText(
        text: TextSpan(
          text: normalText,
          style: const TextStyle(color: MyColors.purpleColor),
          children: <TextSpan>[
            TextSpan(
              text: clickableText,
              style: const TextStyle(
                fontWeight: FontWeight.w400,
                color: MyColors.purpleColor,
              ),
              recognizer: TapGestureRecognizer()..onTap = onTap,
            ),
          ],
        ),
      ),
    );
  }
}
