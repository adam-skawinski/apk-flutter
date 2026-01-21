import 'package:dsw55184/utils/my_colors.dart';
import 'package:flutter/material.dart';

class CustomLoadingIndicators extends StatelessWidget {
  const CustomLoadingIndicators({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SizedBox(
        height: 100,
        width: 100,
        child: CircularProgressIndicator(
          strokeWidth: 10,
          color: MyColors.purpleBorderColor,
        ),
      ),
    );
  }
}
