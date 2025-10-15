import 'dart:math' as math;

import 'package:dnd_character/core/models/app_bar_settings_model.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final AppBarSettingsModel appBarSettings;

  const CustomAppBar({required this.appBarSettings, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        height: preferredSize.height,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (appBarSettings.showBackButton)
              SizedBox(
                width: 36,
                height: 36,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  iconSize: 20,
                  onPressed: () {},
                  icon: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(math.pi)..rotateZ(math.pi / 4),
                    child: Image.asset(
                      'assets/icons/medieval-arrow.png',
                      width: 26,
                      height: 26,
                      color: Colors.black,
                    ),
                  ),
                ),
              )
            else
              const SizedBox(width: 36),
            Expanded(
              child: Text(
                appBarSettings.title,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium,
              ),
            ),
            const SizedBox(width: 36),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56.0);
}
