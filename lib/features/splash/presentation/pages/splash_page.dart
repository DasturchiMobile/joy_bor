import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:joy_bor/core/constants/app_images.dart';
import 'package:joy_bor/core/constants/app_styles.dart';
import 'package:joy_bor/core/shared/app_scaffold.dart';
import 'package:joy_bor/features/auth/presentation/pages/login_page.dart';
import 'package:joy_bor/features/main/presentation/pages/main_page.dart';
import 'package:joy_bor/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:joy_bor/features/splash/presentation/cubit/splash_cubit.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplashCubit, SplashState>(
      buildWhen: (previous, current) => true,
      builder: (context, state) {
        return state.when(
            loading: () => AppScaffold(child: Center(child: SvgPicture.asset(AppImages.logo))),
            onboarding: () => OnboardingPage(),
            auth: () => LoginPage(),
            main: () => MainPage(),
        );
      },
    );
  }
}
