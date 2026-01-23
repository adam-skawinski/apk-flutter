import 'package:dsw55184/utils/my_colors.dart';
import 'package:dsw55184/utils/my_texts.dart';
import 'package:flutter/cupertino.dart';

class EmptyNotes extends StatelessWidget {
  const EmptyNotes({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        MyTexts.emptyNotes,
        style: TextStyle(fontSize: 25, color: MyColors.purpleBorderColor, fontWeight: FontWeight.w400),
      ),
    );
  }
}
