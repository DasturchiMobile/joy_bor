import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:joy_bor/core/constants/app_styles.dart';

import '../constants/app_colors.dart';

class ButtonWidget extends StatelessWidget {
  const ButtonWidget({super.key, required this.text, required this.onPressed});

  final String text;
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 75.h,
      child: CupertinoButton(
        color: AppColors.cxFFD700,
        child: Text(
          text,
          style: AppStyles.w500s28cx000206,
        ),
        onPressed: onPressed,
      ),
    );
  }
}
