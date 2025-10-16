part of 'main_menu_bloc_bloc.dart';

class MainMenuState extends Equatable {
  final bool isLoading;
  final String? error;

  const MainMenuState({this.isLoading = false, this.error});

  MainMenuState copyWith({bool? isLoading, String? error}) {
    return MainMenuState(isLoading: isLoading ?? this.isLoading, error: error);
  }

  @override
  List<Object?> get props => [isLoading, error];
}
