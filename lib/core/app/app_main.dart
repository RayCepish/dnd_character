import 'package:dnd_character/core/app/app_bloc/app_bloc.dart';
import 'package:dnd_character/core/utils/router.dart';
import 'package:dnd_character/core/themes/app_theme.dart';
import 'package:dnd_character/services/setup_dependencies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppMain extends StatelessWidget {
  const AppMain({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AppBloc>(),
      child: MaterialApp.router(
        theme: TAppTheme.druidTheme,
        debugShowCheckedModeBanner: false,
        title: 'DailyBite',
        routerConfig: router,
      ),
    );
  }
}
