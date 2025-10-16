import 'package:dnd_character/core/widgets/main_layout.dart';
import 'package:dnd_character/screens/auth/bloc/auth_bloc.dart';
import 'package:dnd_character/screens/auth/widgets/sign_in_tab.dart';
import 'package:dnd_character/screens/auth/widgets/sign_up_tab.dart';
import 'package:dnd_character/services/setup_dependencies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen>
    with SingleTickerProviderStateMixin {
  late final TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuthBloc>(),

      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.error != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error!)));
          }
        },
        builder: (context, state) {
          return MainLayout(
            child: SafeArea(
              bottom: false,

              child: Column(
                children: [
                  TabBar(
                    padding: EdgeInsets.symmetric(vertical: 32),
                    controller: tabController,

                    indicatorSize: TabBarIndicatorSize.tab,
                    tabs: const [
                      Tab(text: 'Login'),
                      Tab(text: 'Register'),
                    ],
                  ),
                  Expanded(
                    flex: 1,
                    child: TabBarView(
                      controller: tabController,
                      children: [
                        SignInTab(
                          isLoading: state.isLoading,
                          onSubmit: (email, password) {
                            context.read<AuthBloc>().add(
                              SignInRequestedEvent(email, password),
                            );
                          },
                        ),
                        SignUpTab(
                          isLoading: state.isLoading,
                          onSubmit: (email, password, confirm) {
                            if (password != confirm) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Passwords do not match'),
                                ),
                              );
                              return;
                            }

                            context.read<AuthBloc>().add(
                              SignUpRequestedEvent(email, password),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
