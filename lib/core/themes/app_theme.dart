import 'package:dnd_character/core/constants/colors.dart';
import 'package:dnd_character/core/themes/app_bar_theme.dart';
import 'package:dnd_character/core/themes/elevated_button_theme.dart';
import 'package:dnd_character/core/themes/snack_bar_theme.dart';
import 'package:dnd_character/core/themes/tab_bar_theme.dart';
import 'package:dnd_character/core/themes/text_field.dart';
import 'package:dnd_character/core/themes/text_theme.dart';
import 'package:flutter/material.dart';

class TAppTheme {
  TAppTheme._();
  static ThemeData druidTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: TColors.tiffanyBlue,
    textTheme: TTextTheme.lightTextTheme,
    snackBarTheme: TSnackBarTheme.druidSnackBarTheme,
    scaffoldBackgroundColor: TColors.celeste,
    shadowColor: TColors.battleShipGray,
    appBarTheme: TAppBarTheme.druidAppBarTheme,
    elevatedButtonTheme: TElevatedButtonTheme.druidElevatedButtonTheme,
    inputDecorationTheme: TTextFormFieldTheme.druidInputDecorationTheme,
    tabBarTheme: TTabBarThemeData.druidTabBarThemeData,
  );
}
