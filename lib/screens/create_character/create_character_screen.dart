import 'package:dnd_character/core/models/app_bar_settings_model.dart';
import 'package:dnd_character/core/widgets/main_layout.dart';
import 'package:dnd_character/screens/auth/services/auth_service.dart';
import 'package:flutter/material.dart';

class CreateCharacterScreen extends StatelessWidget {
  const CreateCharacterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();

    void logout() async {
      await authService.signOut();
    }

    return MainLayout(
      canPop: false,
      appBarSettings: AppBarSettingsModel(
        title: 'Create Character',
        showBackButton: false,
      ),
      child: Center(
        child: Column(
          children: [
            SizedBox(height: 30),
            ElevatedButton(onPressed: logout, child: Text('logout')),
          ],
        ),
      ),
    );
  }
}
