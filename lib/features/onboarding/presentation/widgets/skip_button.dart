import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:joy_bor/core/constants/app_styles.dart';

import '../../../../core/constants/app_colors.dart';

class SkipButton extends StatelessWidget {
  const SkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 75.h,
      width: 75.w,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.white26),
        ),
        child: CupertinoButton(
          padding: EdgeInsets.zero,
          child: Text("Skip",style: AppStyles.w700s19h24white),
          onPressed: () {},
        ),
      ),
    );
  }
}
