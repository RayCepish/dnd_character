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
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  void _handleSubmit() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onSubmit(_email.text.trim(), _password.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: _email,
            decoration: const InputDecoration(labelText: 'Email'),
            keyboardType: TextInputType.emailAddress,
            validator: (v) => FormValidators.email(v),
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: _password,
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
