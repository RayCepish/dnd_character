import 'package:bloc/bloc.dart';
import 'package:dnd_character/core/constants/storage_keys.dart';
import 'package:dnd_character/core/utils/custom_try_catch.dart';
import 'package:dnd_character/core/utils/resolvers/app_storage_resolver.dart';
import 'package:dnd_character/screens/auth/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService authService;

  AuthBloc({required this.authService}) : super(const AuthState()) {
    on<SignInRequestedEvent>(_onSignInRequested);
    on<SignUpRequestedEvent>(_onSignUpRequested);
    on<SignOutRequestedEvent>(_onSignOutRequested);
  }

  Future<void> _onSignInRequested(
    SignInRequestedEvent event,
    Emitter<AuthState> emit,
  ) async {
    await customTryCatch(showLoader: true, () async {
      final response = await authService.signInWithEmailPassword(
        email: event.email,
        password: event.password,
      );

      final token =
          response.session?.accessToken ??
          await authService.getUserAccessToken();
      await AppStorageResolver.instance.setSecure(
        StorageKeys.authToken,
        token!,
      );

      final refreshToken =
          response.session?.refreshToken ??
          await authService.getUserRefreshToken();
      await AppStorageResolver.instance.setSecure(
        StorageKeys.refreshToken,
        refreshToken!,
      );
    });
    emit(state.copyWith(isLoading: false));
  }

  Future<void> _onSignUpRequested(
    SignUpRequestedEvent event,
    Emitter<AuthState> emit,
  ) async {
    await customTryCatch(showLoader: true, () async {
      final response = await authService.signUpWithEmailPassword(
        email: event.email,
        password: event.password,
      );
      final token =
          response.session?.accessToken ??
          await authService.getUserAccessToken();
      await AppStorageResolver.instance.setSecure(
        StorageKeys.authToken,
        token!,
      );

      final refreshToken =
          response.session?.refreshToken ??
          await authService.getUserRefreshToken();
      await AppStorageResolver.instance.setSecure(
        StorageKeys.refreshToken,
        refreshToken!,
      );
    });
  }

  Future<void> _onSignOutRequested(
    SignOutRequestedEvent event,
    Emitter<AuthState> emit,
  ) async {
    await customTryCatch(() async {
      await authService.signOut();
      await AppStorageResolver.instance.clearSecure();
      await AppStorageResolver.instance.clearPreferences();

      emit(const AuthState(isAuthenticated: false));
    });
  }

  @override
  Future<void> close() {
    print('[AuthBloc] ❌ Bloc closed');
    return super.close();
  }
}
