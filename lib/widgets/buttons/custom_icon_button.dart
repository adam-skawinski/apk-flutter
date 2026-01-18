import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressedButton;

  const CustomIconButton({
    required this.icon,
    required this.onPressedButton,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: onPressedButton, icon: Icon(icon));
  }
}
