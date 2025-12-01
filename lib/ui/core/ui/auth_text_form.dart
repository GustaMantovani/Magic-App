import 'package:flutter/material.dart';
import 'package:magic/ui/core/themes/app_theme.dart';

class AuthTextForm extends StatelessWidget {
  final TextEditingController textController;
  final String labelText;
  final Icon prefixIcon;
  final String? Function(String?) validator;
  final bool obscureText;
  const AuthTextForm({
    super.key,
    required this.textController,
    required this.labelText,
    required this.prefixIcon,
    required this.validator,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: textController,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: prefixIcon,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppTheme.magicColor, width: 2),
        ),
      ),
      obscureText: obscureText,
      validator: validator,
    );
  }
}
