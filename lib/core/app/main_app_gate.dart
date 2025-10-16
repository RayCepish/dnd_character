import 'package:dnd_character/screens/auth/auth_screen.dart';
import 'package:dnd_character/screens/create_character/create_character_screen.dart';
import 'package:dnd_character/screens/main_menu/main_menu_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MainAppGate extends StatelessWidget {
  const MainAppGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        final session = snapshot.hasData ? snapshot.data!.session : null;
        if (session != null) {
          return MainMenuScreen();
        } else {
          return AuthScreen();
        }
      },
    );
  }
}
