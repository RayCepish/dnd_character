import 'package:dnd_character/core/utils/validators/form_validators.dart';
import 'package:flutter/material.dart';

class SignUpTab extends StatefulWidget {
  final void Function(String email, String password, String confirm) onSubmit;
  final bool isLoading;

  const SignUpTab({super.key, required this.onSubmit, this.isLoading = false});

  @override
  State<SignUpTab> createState() => _SignUpTabState();
}

class _SignUpTabState extends State<SignUpTab> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;

  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (formKey.currentState?.validate() ?? false) {
      widget.onSubmit(
        emailController.text.trim(),
        passwordController.text.trim(),
        confirmPasswordController.text.trim(),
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
          TextFormField(
            controller: confirmPasswordController,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Confirm Password'),
            validator: (v) =>
                FormValidators.confirmPassword(v, passwordController.text),
          ),
          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: _handleSubmit,
            child: const Text('Sign Up'),
          ),
        ],
      ),
    );
  }
}
