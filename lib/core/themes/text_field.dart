import 'package:dnd_character/core/constants/colors.dart';
import 'package:flutter/material.dart';

class TTextFormFieldTheme {
  TTextFormFieldTheme._();

  /// Тема для світлого режиму
  static InputDecorationTheme druidInputDecorationTheme = InputDecorationTheme(
    filled: true,
    fillColor: Colors.grey.shade100,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: 16.0,
      vertical: 12.0,
    ),

    // --- Підписи ---
    hintStyle: const TextStyle(fontSize: 16, color: TColors.battleShipGray),
    labelStyle: const TextStyle(fontSize: 16, color: TColors.black),
    floatingLabelStyle: TextStyle(
      fontSize: 16,
      color: Colors.blueGrey.shade700,
    ),

    // --- Іконки ---
    prefixIconColor: TColors.battleShipGray,
    suffixIconColor: TColors.battleShipGray,

    // --- Границі ---
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: TColors.jet, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: TColors.fireEngineRed, width: 1.5),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: TColors.fireEngineRed, width: 2),
    ),
  );
}
