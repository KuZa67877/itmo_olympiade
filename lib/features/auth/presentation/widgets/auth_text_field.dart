import 'package:flutter/material.dart';

class AuthTextField extends StatelessWidget {

  final bool obscureText;

  const AuthTextField
  ({super.key, 
  required this.obscureText
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16),
        color: Colors.greenAccent),
        child: TextField(obscureText: obscureText,decoration: InputDecoration(border: InputBorder.none), )
        ),
    );
  }
}