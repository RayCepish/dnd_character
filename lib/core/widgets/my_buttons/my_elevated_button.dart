import 'package:flutter/material.dart';

class MyElevatedButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  const MyElevatedButton({super.key, required this.onTap, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: ElevatedButton(
        onPressed: () => onTap(),
        style: Theme.of(context).elevatedButtonTheme.style,
        child: Text(text),
      ),
    );
  }
}
