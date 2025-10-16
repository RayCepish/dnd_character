import 'package:bloc/bloc.dart';
import 'package:dnd_character/core/models/character_model/character_model.dart';
import 'package:dnd_character/core/utils/custom_try_catch.dart';
import 'package:dnd_character/screens/characters/services/characters_service.dart';
import 'package:equatable/equatable.dart';

part 'characters_event.dart';
part 'characters_state.dart';

class CharactersBloc extends Bloc<CharactersEvent, CharactersState> {
  final CharactersService charactersService;

  CharactersBloc({required this.charactersService}) : super(CharactersState()) {
    on<GetCharactersEvent>(_onGetCharacters);
  }

  Future<void> _onGetCharacters(
    GetCharactersEvent event,
    Emitter<CharactersState> emit,
  ) async {
    await customTryCatch(showLoader: true, () async {
      final response = await charactersService.fetchUserCharacters();
      emit(state.copyWith(isLoading: false, characters: response));
    });
  }
}
