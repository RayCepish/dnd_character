part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {
  const AuthEvent();
}

final class SignInRequested extends AuthEvent {
  final String email;
  final String password;
  const SignInRequested(this.email, this.password);
}

final class SignUpRequested extends AuthEvent {
  final String email;
  final String password;
  const SignUpRequested(this.email, this.password);
}

final class SignOutRequested extends AuthEvent {
  const SignOutRequested();
}

final class CheckAuthStatus extends AuthEvent {
  const CheckAuthStatus();
}
