part of 'create_character_bloc.dart';

sealed class CreateCharacterEvent {
  const CreateCharacterEvent();
}

final class AddNewCharacterEvent extends CreateCharacterEvent {
  final String characterName;
  const AddNewCharacterEvent(this.characterName);
}
