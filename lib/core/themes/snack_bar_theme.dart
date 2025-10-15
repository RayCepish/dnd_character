import 'package:dnd_character/core/constants/colors.dart';
import 'package:flutter/material.dart';

class TSnackBarTheme {
  TSnackBarTheme._();
  static final druidSnackBarTheme = SnackBarThemeData(
    backgroundColor: TColors.pompAndPower,
    contentTextStyle: const TextStyle(color: TColors.white, fontSize: 15),
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  );
}
