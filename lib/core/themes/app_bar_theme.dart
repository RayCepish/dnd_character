import 'package:dnd_character/core/constants/colors.dart';
import 'package:flutter/material.dart';

class TAppBarTheme {
  TAppBarTheme._();

  static const druidAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: true,
    scrolledUnderElevation: 0,
    backgroundColor: TColors.persianGreen,
    iconTheme: IconThemeData(color: TColors.battleShipGray),
    actionsIconTheme: IconThemeData(color: TColors.battleShipGray),

    titleTextStyle: TextStyle(
      fontSize: 18.0,
      fontWeight: FontWeight.w600,
      color: TColors.black,
    ),
  );
}
