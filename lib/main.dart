import 'package:bloc/bloc.dart';
import 'package:dnd_character/core/app/app_main.dart';
import 'package:dnd_character/core/constants/constants.dart';
import 'package:dnd_character/core/utils/bloc_observer.dart';
import 'package:dnd_character/core/utils/resolvers/app_storage_resolver.dart';
import 'package:dnd_character/services/setup_dependencies.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppStorageResolver.instance.init();
  await Supabase.initialize(
    url: SupabaseConstants.supabaseUrl,
    anonKey: SupabaseConstants.supabaseKey,
  );
  await setupDependencies();
  Bloc.observer = AppBlocObserver();
  runApp(const AppMain());
}
