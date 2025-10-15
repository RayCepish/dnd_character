import 'package:dnd_character/core/app/app_bloc/app_bloc.dart';
import 'package:dnd_character/screens/auth/auth_bloc/auth_bloc.dart';
import 'package:dnd_character/screens/auth/services/auth_service.dart';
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

  // Blocs
  if (!getIt.isRegistered<AppBloc>()) {
    getIt.registerSingleton<AppBloc>(AppBloc());
  }
  if (!getIt.isRegistered<AuthBloc>()) {
    getIt.registerFactory(() => AuthBloc(authService: getIt<AuthService>()));
  }
  //Main app service
  if (!getIt.isRegistered<AppService>()) {
    getIt.registerLazySingleton<AppService>(() => AppService());
  }
}
