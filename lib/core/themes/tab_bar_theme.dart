import 'package:dnd_character/core/constants/colors.dart';
import 'package:dnd_character/core/themes/text_theme.dart';
import 'package:flutter/material.dart';

class TTabBarThemeData {
  TTabBarThemeData._();

  static final druidTabBarThemeData = TabBarThemeData(
    labelStyle: TTextTheme.lightTextTheme.headlineMedium,
    unselectedLabelStyle: TTextTheme.lightTextTheme.titleMedium,
    labelColor: TColors.persianGreen,
    unselectedLabelColor: TColors.jet,
    indicatorColor: TColors.tiffanyBlue,
  );
}
