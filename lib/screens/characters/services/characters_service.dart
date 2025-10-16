import 'package:dnd_character/core/models/character_model/character_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CharactersService {
  final supabase = Supabase.instance.client;

  Future<List<CharacterModel>> fetchUserCharacters() async {
    final user = supabase.auth.currentUser;

    final response = await supabase
        .from('characters')
        .select()
        .eq('user_id', user!.id)
        .order('created_at', ascending: false);

    if (response.isEmpty) return [];

    return (response as List)
        .map((json) => CharacterModel.fromJson(json))
        .toList();
  }
}
