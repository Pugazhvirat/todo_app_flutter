import 'package:flutter/material.dart';

class AuthTextField extends StatelessWidget {
  final String hint;

  const AuthTextField({super.key, required this.hint});

  @override
  Widget build(BuildContext context) {
    return TextField(decoration: InputDecoration(hintText: hint));
  }
}
