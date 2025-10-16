part of 'characters_bloc.dart';

class CharactersState extends Equatable {
  final List<CharacterModel>? characters;
  final bool isLoading;
  final String? error;

  const CharactersState({this.isLoading = false, this.error, this.characters});

  CharactersState copyWith({
    List<CharacterModel>? characters,
    bool? isLoading,
    String? error,
  }) {
    return CharactersState(
      characters: [],
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [characters, isLoading, error];
}
