import 'dart:ui';

import 'package:flutter/material.dart';

class AppColors {
  // app primary colors
  static const darkpurple = Color(0xFF440D7E);
  static const whiteColor = Color(0xFFFFFFFF);
  static const blackColor = Color(0xFF111111);
  static const blacktextColor = Color(0xFF2E2E2E);
  static const greyColor = Color(0xFFE0E0E0);

  // shades of pink

  static const primaryPinkColor = Color(0xFFFF007B);
  static const linearGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [darkpurple, primaryPinkColor],
  );
}
