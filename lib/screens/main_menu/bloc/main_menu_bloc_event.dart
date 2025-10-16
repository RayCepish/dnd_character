part of 'main_menu_bloc_bloc.dart';

sealed class MainMenuBlocEvent {
  const MainMenuBlocEvent();
}

class SignOutEvent extends MainMenuBlocEvent {}
