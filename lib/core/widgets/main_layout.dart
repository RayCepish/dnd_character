import 'package:dnd_character/core/app/app_bloc/app_bloc.dart';
import 'package:dnd_character/core/models/app_bar_settings_model.dart';
import 'package:dnd_character/core/widgets/custom_widgets/custom_app_bar.dart';
import 'package:dnd_character/core/widgets/custom_widgets/custom_app_loader.dart';
import 'package:dnd_character/services/setup_dependencies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  final bool? canPop;
  final AppBarSettingsModel? appBarSettings;

  const MainLayout({
    required this.child,
    this.canPop,
    this.appBarSettings,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<AppBloc>(),
      child: BlocListener<AppBloc, AppState>(
        listenWhen: (prev, curr) => curr.error != prev.error,
        listener: (context, state) {
          if (state.error != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error!)));

            context.read<AppBloc>().add(ClearErrorEvent());
          }
        },
        child: PopScope(
          canPop: canPop ?? true,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SizedBox(
                width: constraints.maxWidth,
                height: constraints.maxHeight,
                child: Scaffold(
                  resizeToAvoidBottomInset: false,
                  appBar: switch (appBarSettings) {
                    final settings? => CustomAppBar(appBarSettings: settings),
                    null => null,
                  },
                  body: Stack(
                    children: [
                      Positioned(
                        bottom: 0,
                        child: Opacity(
                          opacity: 0.3,
                          child: Image.asset(
                            'assets/background_images/druid.png',
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: child,
                      ),

                      const CustomAppLoader(),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
