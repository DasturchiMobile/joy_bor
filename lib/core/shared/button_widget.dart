import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:joy_bor/core/constants/app_styles.dart';

import '../constants/app_colors.dart';

class ButtonWidget extends StatelessWidget {
  const ButtonWidget({super.key, required this.text, required this.onPressed, this.height, this.style, this.padding, this.isLoading, this.color, this.icon});

  final String text;
  final Function() onPressed;
  final double? height;
  final TextStyle? style;
  final EdgeInsets? padding;
  final bool? isLoading;
  final Color? color;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 60.h,
      child: CupertinoButton(
        padding: padding ?? EdgeInsets.zero,
        color: color ?? AppColors.cxFFD700,
        child: (isLoading ?? false) ? SizedBox(height: 24.r,width: 24.r,child: CircularProgressIndicator(color: AppColors.white),) : Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if(icon != null)icon!,
            if(icon != null)12.horizontalSpace,
            Text(
              text,
              style: style ?? AppStyles.w500s16cx000206,
            ),
          ],
        ),
        onPressed: onPressed,
      ),
    );
  }
}
