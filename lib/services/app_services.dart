import 'package:dnd_character/core/app/app_bloc/app_bloc.dart';
import 'package:dnd_character/services/setup_dependencies.dart';

class AppService {
  final AppBloc _appBloc = getIt<AppBloc>();

  void showLoader() => _appBloc.add(ShowLoaderEvent());

  void hideLoader() => _appBloc.add(HideLoaderEvent());
  void showError(String message) => _appBloc.add(ShowErrorEvent(message));
}
