import 'package:dnd_character/core/app/app_bloc/app_bloc.dart';
import 'package:dnd_character/screens/auth/bloc/auth_bloc.dart';
import 'package:dnd_character/screens/auth/services/auth_service.dart';
import 'package:dnd_character/screens/characters/services/characters_service.dart';
import 'package:dnd_character/screens/create_character/bloc/create_character_bloc.dart';
import 'package:dnd_character/screens/create_character/services/create_character_service.dart';
import 'package:dnd_character/screens/main_menu/bloc/main_menu_bloc_bloc.dart';
import 'package:dnd_character/screens/main_menu/services/main_menu_service.dart';
import 'package:dnd_character/services/app_services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();

  if (!getIt.isRegistered<SharedPreferences>()) {
    getIt.registerSingleton<SharedPreferences>(sharedPreferences);
  }
  if (!getIt.isRegistered<FlutterSecureStorage>()) {
    getIt.registerSingleton<FlutterSecureStorage>(const FlutterSecureStorage());
  }
  // Services
  if (!getIt.isRegistered<AuthService>()) {
    getIt.registerLazySingleton(() => AuthService());
  }
  if (!getIt.isRegistered<MainMenuService>()) {
    getIt.registerLazySingleton(() => MainMenuService());
  }
  if (!getIt.isRegistered<CharactersService>()) {
    getIt.registerLazySingleton(() => CharactersService());
  }
  if (!getIt.isRegistered<CreateCharacterService>()) {
    getIt.registerLazySingleton(() => CreateCharacterService());
  }

  // Blocs
  if (!getIt.isRegistered<AppBloc>()) {
    getIt.registerSingleton<AppBloc>(AppBloc());
  }
  if (!getIt.isRegistered<AuthBloc>()) {
    getIt.registerFactory(() => AuthBloc(authService: getIt<AuthService>()));
  }
  if (!getIt.isRegistered<MainMenuBloc>()) {
    getIt.registerFactory(
      () => MainMenuBloc(mainMenuService: getIt<MainMenuService>()),
    );
  }
  if (!getIt.isRegistered<CreateCharacterBloc>()) {
    getIt.registerFactory(
      () => CreateCharacterBloc(
        createCharacterService: getIt<CreateCharacterService>(),
      ),
    );
  }

  //Main app service
  if (!getIt.isRegistered<AppService>()) {
    getIt.registerLazySingleton<AppService>(() => AppService());
  }
}
