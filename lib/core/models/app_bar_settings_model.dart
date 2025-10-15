import 'package:flutter/material.dart';

class AppBarSettingsModel {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackButtonPressed;
  AppBarSettingsModel({
    required this.title,
    this.showBackButton = true,
    this.onBackButtonPressed,
  });
}
