import 'package:dnd_character/core/models/app_bar_settings_model.dart';
import 'package:dnd_character/core/widgets/main_layout.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CreateCharacterScreen extends StatelessWidget {
  const CreateCharacterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    void create() async {
      final userId = Supabase.instance.client.auth.currentUser!.id;

      await Supabase.instance.client.from('characters').insert({
        'user_id': userId,
        'name': 'Loh pedailniy',
        'race': 'Ogre',
        'class': 'Barbarian',
        'level': 5,
        'stats': {'dex': 20, 'str': 10, 'int': 12},
      });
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
            ElevatedButton(onPressed: create, child: Text('logout')),
          ],
        ),
      ),
    );
  }
}
