import 'package:dnd_character/core/utils/validators/form_validators.dart';
import 'package:flutter/material.dart';

class SignInTab extends StatefulWidget {
  final void Function(String email, String password) onSubmit;
  final bool isLoading;

  const SignInTab({super.key, required this.onSubmit, this.isLoading = false});

  @override
  State<SignInTab> createState() => _SignInTabState();
}

class _SignInTabState extends State<SignInTab> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (formKey.currentState?.validate() ?? false) {
      widget.onSubmit(
        emailController.text.trim(),
        passwordController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: emailController,
            decoration: const InputDecoration(labelText: 'Email'),
            keyboardType: TextInputType.emailAddress,
            validator: (v) => FormValidators.email(v),
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: passwordController,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Password'),
            validator: (v) => FormValidators.password(v),
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: _handleSubmit, child: const Text('Login')),
        ],
      ),
    );
  }
}
