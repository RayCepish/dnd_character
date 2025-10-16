import 'package:dnd_character/core/models/app_bar_settings_model.dart';
import 'package:dnd_character/core/utils/resolvers/app_message_resolver.dart';
import 'package:dnd_character/core/utils/validators/form_validators.dart';
import 'package:dnd_character/core/widgets/main_layout.dart';
import 'package:dnd_character/core/widgets/my_buttons/my_elevated_button.dart';
import 'package:dnd_character/screens/create_character/bloc/create_character_bloc.dart';
import 'package:dnd_character/services/setup_dependencies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateCharacterScreen extends StatefulWidget {
  const CreateCharacterScreen({super.key});

  @override
  State<CreateCharacterScreen> createState() => _CreateCharacterScreenState();
}

class _CreateCharacterScreenState extends State<CreateCharacterScreen> {
  final formKey = GlobalKey<FormState>();

  late final TextEditingController nameController;

  void create() async {
    if (formKey.currentState?.validate() ?? false) {
      context.read<CreateCharacterBloc>().add(
        AddNewCharacterEvent(nameController.text),
      );
    }
  }

  @override
  void initState() {
    nameController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return BlocProvider(
      create: (context) => getIt<CreateCharacterBloc>(),
      child: BlocConsumer<CreateCharacterBloc, CreateCharacterState>(
        listener: (context, state) {
          AppMessageResolver.handleError(context, state.error);
        },
        builder: (context, state) {
          return MainLayout(
            canPop: false,
            appBarSettings: AppBarSettingsModel(
              title: 'Create Character',
              showBackButton: false,
            ),
            child: Form(
              key: formKey,
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Spacer(),
                  Text(
                    'And so, what name should mere mortals remember?',
                    style: textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Name'),
                    validator: (v) => FormValidators.requiredField(v),
                  ),

                  MyElevatedButton(
                    onTap: () {
                      if (formKey.currentState?.validate() ?? false) {
                        context.read<CreateCharacterBloc>().add(
                          AddNewCharacterEvent(nameController.text),
                        );
                      }
                    },
                    text: 'Remember me!!',
                  ),
                  Spacer(flex: 2),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
