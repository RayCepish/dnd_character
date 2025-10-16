part of 'create_character_bloc.dart';

class CreateCharacterState extends Equatable {
  final bool isLoading;
  final String? error;

  const CreateCharacterState({this.isLoading = false, this.error});

  CreateCharacterState copyWith({bool? isLoading, String? error}) {
    return CreateCharacterState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [isLoading, error];
}
