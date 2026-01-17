import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:drawly/core/theme/app_fonts.dart';

class AppInput extends StatelessWidget {
  const AppInput({
    super.key,
    required this.label,
    required this.hint,
    this.obscureText = false,
    this.controller,
    this.validator,
    this.onChanged,
  });

  final String label;
  final String hint;
  final bool obscureText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF87858F), width: 0.5),
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [
              BoxShadow(
                color: Color(0x33E3E3E3),
                blurRadius: 40,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppFonts.label),
              const SizedBox(height: 8),
              TextFormField(
                controller: controller,
                obscureText: obscureText,
                onChanged: onChanged,
                validator: validator,
                style: AppFonts.input.copyWith(color: Colors.white),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: AppFonts.input,
                  border: const UnderlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xFF87858F),
                      width: 0.3,
                    ),
                  ),
                  errorStyle: AppFonts.label.copyWith(color: Colors.red),
                  isCollapsed: true,
                  contentPadding: const EdgeInsets.only(bottom: 8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
