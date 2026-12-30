import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class CustomFieldTextView extends StatefulWidget {
  const CustomFieldTextView({
    super.key,
    required this.hintText,
    this.suffix,
    required this.keyboardType,
    required this.hintFeild,
    this.controller,
  });

  final String hintText;
  final IconData? suffix;
  final TextInputType keyboardType;
  final String hintFeild;
  final TextEditingController? controller;

  @override
  State<CustomFieldTextView> createState() => _CustomFieldTextViewState();
}

class _CustomFieldTextViewState extends State<CustomFieldTextView> {
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    final isPassword = widget.keyboardType == TextInputType.visiblePassword;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: widget.controller,
        obscureText: isPassword && !_isPasswordVisible,
        keyboardType: widget.keyboardType,
        decoration: InputDecoration(
          hintText: widget.hintFeild,
          label: Text(
            widget.hintText,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          suffixIcon: isPassword
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: AppColors.primary,
                  ),
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.primary),
          ),
        ),
      ),
    );
  }
}
