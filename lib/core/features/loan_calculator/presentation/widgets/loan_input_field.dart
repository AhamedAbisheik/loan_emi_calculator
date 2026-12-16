
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:loan_emi_calculator/core/theme/app_theme.dart';


class LoanInputField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final IconData icon;
  final String? prefix;
  final String? suffix;
  final bool allowDecimal;
  final String? Function(String?) validator;

  const LoanInputField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    required this.icon,
    required this.validator,
    this.prefix,
    this.suffix,
    this.allowDecimal = false,
  });

  @override
  Widget build(BuildContext context) {
    final pattern = allowDecimal
        ? RegExp(r'^\d*\.?\d*$')
        : RegExp(r'^\d*$');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textColor,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.numberWithOptions(
            decimal: allowDecimal,
          ),
          inputFormatters: [
            FilteringTextInputFormatter.allow(pattern),
          ],
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(
              icon,
              color: AppTheme.secondaryTextColor,
            ),
            prefixText: prefix,
            suffixText: suffix,
          ),
        ),
      ],
    );
  }
}
