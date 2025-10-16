import 'package:dnd_character/core/models/app_bar_settings_model.dart';
import 'package:dnd_character/core/widgets/main_layout.dart';
import 'package:dnd_character/core/widgets/my_buttons/my_elevated_button.dart';
import 'package:dnd_character/screens/main_menu/bloc/main_menu_bloc_bloc.dart';
import 'package:dnd_character/services/setup_dependencies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<MainMenuBloc>(),
      child: MainLayout(
        canPop: false,
        appBarSettings: AppBarSettingsModel(
          title: 'Main menu',
          showBackButton: false,
        ),
        child: Column(
          children: [
            MyElevatedButton(onTap: () {}, text: 'My profile'),
            MyElevatedButton(
              onTap: () {
                context.go('my_characters');
              },
              text: 'My characters',
            ),
            MyElevatedButton(onTap: () {}, text: 'Settings'),
            MyElevatedButton(
              onTap: () {
                context.read<MainMenuBloc>().add(SignOutEvent());
              },
              text: 'Log out',
            ),
          ],
        ),
      ),
    );
  }
}
