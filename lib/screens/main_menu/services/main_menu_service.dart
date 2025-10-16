import 'package:supabase_flutter/supabase_flutter.dart';

class MainMenuService {
  final _supabase = Supabase.instance.client;

  Future<void> onSignOut() async {
    await _supabase.auth.signOut();
  }
}
