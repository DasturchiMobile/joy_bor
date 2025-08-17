
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract class AppStyles {
  static const String sora = 'Sora';

  static TextStyle w700s19h24white = GoogleFonts.sora(
    fontWeight: FontWeight.w700,
    fontSize: 19.sp,
    height: 24 / 19,
    color: AppColors.white,
  );

  static TextStyle w500s28cx000206 = GoogleFonts.sora(
    fontWeight: FontWeight.w500,
    fontSize: 28.sp,
    color: AppColors.cx000206,
  );

  static TextStyle w500s18cx000206 = GoogleFonts.sora(
    fontWeight: FontWeight.w500,
    fontSize: 18.sp,
    color: AppColors.cx000206,
  );

  static TextStyle w500s16cx000206 = GoogleFonts.sora(
    fontWeight: FontWeight.w500,
    fontSize: 16.sp,
    color: AppColors.cx000206,
  );

  static TextStyle w500s24cx000206 = GoogleFonts.sora(
    fontWeight: FontWeight.w500,
    fontSize: 24.sp,
    height: 1.4,
    color: AppColors.cx000206,
  );

  static TextStyle w400s20h145white70 = GoogleFonts.sora(
    fontSize: 20.sp,
    height: 1.45,
    color: AppColors.white70,
    fontWeight: FontWeight.w400,
  );

  static TextStyle w400s15h100white70 = GoogleFonts.sora(
    fontSize: 15.sp,
    height: 1.4,
    color: AppColors.white70,
    fontWeight: FontWeight.w400,
  );
  static TextStyle w400s14h100white = GoogleFonts.sora(
    fontSize: 14.sp,
    height: 1.4,
    color: AppColors.white,
    fontWeight: FontWeight.w400,
  );
  static TextStyle w400s14h100white70 = GoogleFonts.sora(
    fontSize: 14.sp,
    height: 1.4,
    color: AppColors.white70,
    fontWeight: FontWeight.w400,
  );




  static TextStyle w400s11h100white70 = GoogleFonts.sora(
    fontSize: 11.sp,
    height: 1.4,
    color: AppColors.white70,
    fontWeight: FontWeight.w400,
  );

  static TextStyle w400s15h100Yellow = GoogleFonts.sora(
    fontSize: 15.sp,
    height: 1.1,
    color: AppColors.cxFFD700,
    fontWeight: FontWeight.w400,
  );

  static TextStyle w500s15h100white = GoogleFonts.sora(
    fontSize: 15.sp,
    height: 1,
    color: AppColors.white,
    fontWeight: FontWeight.w500,
  );

  static TextStyle w600s28h145white = GoogleFonts.sora(
    fontSize: 28.sp,
    height: 1.19,
    color: AppColors.white,
    fontWeight: FontWeight.w600,
  );




}
