import 'package:email_checker_pro/email_checker_pro.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:joy_bor/core/constants/app_colors.dart';
import 'package:joy_bor/core/constants/app_images.dart';
import 'package:joy_bor/core/constants/app_styles.dart';
import 'package:joy_bor/core/router/app_routes.dart';
import 'package:joy_bor/core/shared/app_textfield.dart';
import 'package:joy_bor/core/shared/button_widget.dart';
import 'package:joy_bor/core/utils/utils.dart';
import 'package:joy_bor/features/auth/presentation/cubits/auth_cubit/auth_cubit.dart';
import 'package:joy_bor/features/splash/presentation/cubit/splash_cubit.dart';

class LoginBody extends StatefulWidget {
  const LoginBody({super.key});

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        state.whenOrNull(
          failure: (e) {
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(
                  content: Text(e.message, style: AppStyles.w500s15h100white),
                  backgroundColor: AppColors.red,
                ),
              );
          },
          success: (e) {
            context.read<SplashCubit>().main();
          },
        );
      },
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.w),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(child: SvgPicture.asset(AppImages.logo, height: 44.h)),
                    80.verticalSpace,
                    Text("Email address", style: AppStyles.w400s15h100white70),
                    8.verticalSpace,
                    AppTextField(
                      controller: _emailController,
                      validator: (text) => Utils.emailValidator(text),
                      hint: "Enter your email",
                    ),
                    12.verticalSpace,
                    Text("Password", style: AppStyles.w400s15h100white70),
                    8.verticalSpace,
                    AppTextField(
                      controller: _passwordController,
                      obscureText: true,
                      validator: (text) => Utils.validator(text, minLen: 8, message: "Password must be at least 8 characters"),
                      hint: "Enter your password",
                    ),
                    12.verticalSpace,
                    ButtonWidget(
                      text: "login",
                      padding: EdgeInsets.zero,
                      style: AppStyles.w500s18cx000206,
                      isLoading: state.whenOrNull(loading: () => true) ?? false,
                      onPressed: () {
                        if(!_formKey.currentState!.validate())return;
                        context.read<AuthCubit>().login(
                          email: _emailController.text,
                          password: _passwordController.text,
                        );
                      },
                    ),
                    12.verticalSpace,
                    ButtonWidget(
                      text: "Register",
                      color: AppColors.white70,
                      padding: EdgeInsets.zero,
                      style: AppStyles.w500s18cx000206,
                      isLoading: state.whenOrNull(loading: () => true) ?? false,
                      onPressed: () {
                        context.push(AppRoutes.register);
                      },
                    ),
                    Spacer(flex: 3),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "By signing up you agree to our ",
                        style: AppStyles.w400s15h100white70,
                        children: [
                          TextSpan(text: "Terms\n", style: AppStyles.w400s15h100Yellow),
                          TextSpan(text: " and ", style: AppStyles.w400s15h100white70),
                          TextSpan(text: "Conditions of Use", style: AppStyles.w400s15h100Yellow),
                        ]
                      ),
                    ),
                    Spacer(flex: 2),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
