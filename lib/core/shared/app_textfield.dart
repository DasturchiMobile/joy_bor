import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:joy_bor/core/constants/app_colors.dart';

import '../constants/app_styles.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({super.key, this.hint, this.controller, this.validator, this.prefixIcon, this.obscureText, this.suffixIcon, this.fillColor});
  final String? hint;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool? obscureText;
  final Color? fillColor;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator,
      controller: widget.controller,
      style: AppStyles.w400s15h100white70,
      obscureText: widget.obscureText ?? false,
      decoration: InputDecoration(
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.suffixIcon,
        hintText: widget.hint,
        hintStyle: AppStyles.w400s15h100white70,
        filled: true,
        fillColor: widget.fillColor ?? AppColors.white26,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
