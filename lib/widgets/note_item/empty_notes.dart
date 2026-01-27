import 'package:dsw55184/utils/my_colors.dart';
import 'package:flutter/cupertino.dart';

class ScreenMessage extends StatelessWidget {
  final String textMessage;

  const ScreenMessage({this.textMessage = 'Message', super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        textMessage,
        style: const TextStyle(
          fontSize: 25,
          color: MyColors.purpleBorderColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
