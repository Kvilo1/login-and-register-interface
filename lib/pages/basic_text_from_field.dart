import 'package:dsw56002/utils/app_colors.dart';
import 'package:flutter/material.dart';

class BasicTextFormField extends StatefulWidget {
  final String hintText;
  final IconData icon;
  final bool obscureText;
  final TextEditingController? controller;
  final String? errorText;

  const BasicTextFormField({
    required this.hintText, required this.icon, super.key,
    this.obscureText = false,
    this.controller,
    this.errorText,
  });

  @override
  State<BasicTextFormField> createState() => _BasicTextFormFieldState();
}

class _BasicTextFormFieldState extends State<BasicTextFormField> {
  bool _isObscured = true;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: widget.obscureText && _isObscured,
      decoration: InputDecoration(
        prefixIcon: Icon(widget.icon, color: AppColors.purpleText),

        suffixIcon: widget.obscureText
            ? IconButton(
          icon: Icon(
            _isObscured ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey,
          ),
          onPressed: () {
            setState(() {
              _isObscured = !_isObscured;
            });
          },
        )
            : null,

        hintText: widget.hintText,
        errorText: widget.errorText,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppColors.purpleText),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppColors.purpleText, width: 2),
        ),

        contentPadding:
        const EdgeInsets.symmetric(vertical: 18, horizontal: 14),
      ),
    );
  }
}
