import 'package:flutter/material.dart';
import '../../core/theme/URBONT_colors.dart';
import '../../core/theme/URBONT_typography.dart';
import '../../core/theme/URBONT_spacing.dart';

class AppInput extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final int maxLines;
  final bool enabled;
  
  const AppInput({
    required this.label,
    this.hint,
    this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.suffixIcon,
    this.prefixIcon,
    this.maxLines = 1,
    this.enabled = true,
    super.key,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: URBONTTypography.label),
        const SizedBox(height: URBONTSpacing.sm),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          validator: validator,
          maxLines: maxLines,
          enabled: enabled,
          style: URBONTTypography.body,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: URBONTTypography.body.copyWith(
              color: URBONTColors.textSecondary,
            ),
            filled: true,
            fillColor: enabled ? Colors.white : URBONTColors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(URBONTRadius.lg),
              borderSide: const BorderSide(color: URBONTColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(URBONTRadius.lg),
              borderSide: const BorderSide(color: URBONTColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(URBONTRadius.lg),
              borderSide: const BorderSide(color: URBONTColors.accent, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(URBONTRadius.lg),
              borderSide: const BorderSide(color: URBONTColors.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(URBONTRadius.lg),
              borderSide: const BorderSide(color: URBONTColors.error, width: 2),
            ),
            suffixIcon: suffixIcon,
            prefixIcon: prefixIcon,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: URBONTSpacing.md,
              vertical: URBONTSpacing.md,
            ),
          ),
        ),
      ],
    );
  }
}
