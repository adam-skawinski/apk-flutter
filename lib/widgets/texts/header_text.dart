import 'package:dsw55184/utils/my_colors.dart';
import 'package:flutter/cupertino.dart';

class HeaderText extends StatelessWidget {
  final String text;

  const HeaderText({required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          color: MyColors.purpleColor,
          fontWeight: FontWeight.w400,
          fontSize: 30,
        ),
      ),
    );
  }
}
