import 'package:dnd_character/core/models/character_model/character_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CreateCharacterService {
  final _supabase = Supabase.instance.client;

  Future<CharacterModel?> createCharacter({required String name}) async {
    final userId = _supabase.auth.currentUser!.id;

    final response = await _supabase
        .from('characters')
        .insert({'user_id': userId, 'name': name, 'level': 1})
        .select()
        .single();

    return CharacterModel.fromJson(response);
  }
}
