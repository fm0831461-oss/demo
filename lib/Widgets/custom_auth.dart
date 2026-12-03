import 'package:flutter/material.dart';

class CustomAuth extends StatelessWidget {
  final String label;
  final IconData prefixIcon;
  final TextEditingController controll;
  final bool obscure;
  const CustomAuth({
    super.key,
    required this.label,
    required this.prefixIcon,
    required this.controll,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controll,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "fill data";
        } else if (label == "Name" && value.length < 3) {
          return "Name must be more than 3";
        } else if (label == "Password" && value.length < 8) {
          return "password must be more than 8";
        } else if (label == "Email" && !value.contains("@gmail.com")) {
          return "Email in valid";
        }
        return null;
      },
      obscureText: obscure,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        labelText: label,
        prefixIcon: Icon(prefixIcon),
      ),
    );
  }
}
