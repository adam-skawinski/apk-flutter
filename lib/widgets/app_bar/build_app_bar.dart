import 'package:dsw55184/utils/my_texts.dart';
import 'package:flutter/material.dart';

PreferredSizeWidget buildAppBar({
  required VoidCallback? onLogout,
}) {
  return AppBar(
    title: const Text(MyTexts.myNotes),
    actions: [
      IconButton(onPressed: onLogout ?? () {}, icon: const Icon(Icons.logout)),
    ],
  );
}
