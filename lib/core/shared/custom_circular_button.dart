import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';

class CustomCircularButton extends StatelessWidget {
  const CustomCircularButton({super.key, required this.icon, required this.onTap});
  final String icon;
  final Function() onTap;


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56.r,
      width: 56.r,
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        borderRadius: BorderRadius.circular(100.r),
        color: AppColors.white26,
        child: SvgPicture.asset(icon,height: 24.r), onPressed: onTap,),
    );
  }
}
