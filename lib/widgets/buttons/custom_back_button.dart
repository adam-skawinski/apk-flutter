import 'package:dsw55184/utils/my_icons.dart';
import 'package:flutter/material.dart';

class CustomBackButton extends StatelessWidget {
  final String text;
  final VoidCallback onPress;

  const CustomBackButton({
    super.key,
    required this.text,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: TextButton.icon(
        onPressed: onPress,
        style: TextButton.styleFrom(padding: EdgeInsets.zero),
        icon: Image.asset(MyIcons.backIcon),
        label: Text(text),
      ),
    );
  }
}
