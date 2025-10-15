import 'package:dnd_character/services/app_services.dart';
import 'package:dnd_character/services/setup_dependencies.dart';
import 'package:flutter/material.dart';

Future<bool> customTryCatch(
  Future<void> Function() action, {
  bool rethrowError = false,
  bool showLoader = false,
}) async {
  try {
    if (showLoader) getIt<AppService>().showLoader();

    await action();

    return true;
  } catch (e) {
    debugPrint('❌ Exception: $e');
    getIt<AppService>().showError(e.toString());
    if (rethrowError) rethrow;
    return false;
  } finally {
    getIt<AppService>().hideLoader();
  }
}
