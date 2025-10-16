import 'package:dnd_character/core/app/main_app_gate.dart';
import 'package:dnd_character/screens/create_character/create_character_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

//in future create and add screens for navigation
final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const MainAppGate();
      },
      routes: [
        GoRoute(path: 'profile', builder: (_, __) => Container()),
        GoRoute(
          path: 'my_characters',
          builder: (_, __) => Container(),
          routes: [
            GoRoute(
              path: 'create_character',
              builder: (_, __) => CreateCharacterScreen(),
            ),
            GoRoute(path: 'character_menu', builder: (_, __) => Container()),
          ],
        ),
        GoRoute(path: 'settings', builder: (_, __) => Container()),
      ],
    ),
  ],
);
