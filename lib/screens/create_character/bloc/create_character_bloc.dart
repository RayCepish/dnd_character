import 'package:bloc/bloc.dart';
import 'package:dnd_character/core/utils/custom_try_catch.dart';
import 'package:dnd_character/screens/create_character/services/create_character_service.dart';
import 'package:equatable/equatable.dart';

part 'create_character_event.dart';
part 'create_character_state.dart';

class CreateCharacterBloc
    extends Bloc<CreateCharacterEvent, CreateCharacterState> {
  final CreateCharacterService createCharacterService;

  CreateCharacterBloc({required this.createCharacterService})
    : super(const CreateCharacterState()) {
    on<AddNewCharacterEvent>(_onCreateCharacter);
  }
  Future<void> _onCreateCharacter(
    AddNewCharacterEvent event,
    Emitter<CreateCharacterState> emit,
  ) async {
    await customTryCatch(showLoader: true, () async {
      await createCharacterService.createCharacter(name: event.characterName);
      emit(state.copyWith(isLoading: false));
    });
  }
}
