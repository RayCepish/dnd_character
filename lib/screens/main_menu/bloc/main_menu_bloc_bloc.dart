import 'package:bloc/bloc.dart';
import 'package:dnd_character/core/utils/custom_try_catch.dart';
import 'package:dnd_character/screens/main_menu/services/main_menu_service.dart'
    show MainMenuService;
import 'package:equatable/equatable.dart';

part 'main_menu_bloc_event.dart';
part 'main_menu_bloc_state.dart';

class MainMenuBloc extends Bloc<MainMenuBlocEvent, MainMenuState> {
  final MainMenuService mainMenuService;

  MainMenuBloc({required this.mainMenuService}) : super(const MainMenuState()) {
    on<SignOutEvent>(_onSignOut);
  }
  Future<void> _onSignOut(
    SignOutEvent event,
    Emitter<MainMenuState> emit,
  ) async {
    await customTryCatch(showLoader: true, () async {
      await mainMenuService.onSignOut();
      emit(state.copyWith(isLoading: false));
    });
  }
}
