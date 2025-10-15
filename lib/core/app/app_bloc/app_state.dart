part of 'app_bloc.dart';

@immutable
class AppState {
  final bool isLoading;
  final int currentStep;
  final int totalSteps;
  final String? error;

  const AppState({
    this.isLoading = false,
    this.currentStep = 0,
    this.totalSteps = 60,
    this.error,
  });

  AppState copyWith({
    bool? isLoading,
    int? currentStep,
    int? totalSteps,
    String? error,
  }) {
    return AppState(
      isLoading: isLoading ?? this.isLoading,
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps ?? this.totalSteps,
      error: error,
    );
  }

  static AppState initial() => const AppState(isLoading: false, error: null);
}
