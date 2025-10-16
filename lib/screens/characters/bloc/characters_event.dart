part of 'characters_bloc.dart';

sealed class CharactersEvent {
  const CharactersEvent();
}

class GetCharactersEvent extends CharactersEvent {}
