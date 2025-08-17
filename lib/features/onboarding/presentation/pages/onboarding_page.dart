import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:joy_bor/core/constants/app_colors.dart';
import 'package:joy_bor/core/constants/app_styles.dart';
import 'package:joy_bor/core/services/local_storage.dart';
import 'package:joy_bor/core/shared/button_widget.dart';
import 'package:joy_bor/features/onboarding/presentation/widgets/skip_button.dart';
import 'package:joy_bor/features/splash/presentation/cubit/splash_cubit.dart';

import '../mixins/onboarding_page_mixin.dart';

class OnboardingPage extends StatelessWidget with OnboardingPageMixin {
  OnboardingPage({super.key});
  final ValueNotifier<int> _index = ValueNotifier(0);
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: _index,
        builder: (context, value, child) {
          final data = list[value];
          return Stack(
            fit: StackFit.expand,
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: list.length,
                onPageChanged: (index) => _index.value = index,
                itemBuilder: (context, index) {
                  final _data = list[index];
                  return _backImage(_data.image);
                },
              ),
              _gradient(),
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 26.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    spacing: 20.h,
                    children: [
                      Text(list[value].title, style: AppStyles.w600s28h145white),
                      Text(data.subtitle, style: AppStyles.w400s20h145white70),
                      22.verticalSpace,
                      Row(
                        children: List.generate(
                          list.length,
                              (i) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: SizedBox(
                              height: 4,
                              width: 56,
                              child: ColoredBox(
                                color: i == data.id
                                    ? AppColors.white
                                    : AppColors.white70,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        spacing: 12.w,
                        children: [
                          SkipButton(),
                          Expanded(
                            child: ButtonWidget(
                              height: 75.h,
                              text: "Get Started",
                              style: AppStyles.w500s24cx000206,
                              onPressed: () async {
                                if((value + 1) == list.length){
                                  context.read<SplashCubit>().skipOnboarding();
                                } else {
                                  _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.decelerate);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }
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

  Widget _backImage(String image) {
    return Image.asset(image, fit: BoxFit.cover);
  }
}
