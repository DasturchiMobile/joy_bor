import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:joy_bor/core/constants/app_colors.dart';
import 'package:joy_bor/core/constants/app_images.dart';
import 'package:joy_bor/core/constants/app_styles.dart';
import 'package:joy_bor/core/shared/button_widget.dart';
import 'package:joy_bor/features/onboarding/presentation/widgets/skip_button.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          _backImage(),
          _gradient(),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 26.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                spacing: 20.h,
                children: [
                  Text(
                    "Where do you want to discover?",
                    style: AppStyles.w600s28h145white,
                  ),
                  Text(
                    "We’ve got everything you need to find your next trip. We are ready to go big in 2023.",
                    style: AppStyles.w400s20h145white70,
                  ),
                  22.verticalSpace,
                  Row(
                    children: List.generate(
                      3,
                      (i) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: SizedBox(
                          height: 4,
                          width: 56,
                          child: ColoredBox(
                            color: i == 0 ? AppColors.white : AppColors.white70,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    spacing: 12.w,
                    children: [
                      SkipButton(),
                      Expanded(child: ButtonWidget(text: "Get Started", onPressed: (){},),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _gradient() {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            Colors.transparent,
            AppColors.cx000206.withOpacity(0.8),
            AppColors.cx000206,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );
  }

  Widget _backImage() {
    return Image.asset(AppImages.onboarding1);
  }
}
