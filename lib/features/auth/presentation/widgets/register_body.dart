import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:joy_bor/core/utils/utils.dart';
import 'package:joy_bor/features/auth/presentation/cubits/auth_cubit/auth_cubit.dart';
import 'package:joy_bor/features/auth/presentation/cubits/auth_cubit/auth_cubit.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_styles.dart';
import '../../../../core/shared/app_textfield.dart';
import '../../../../core/shared/button_widget.dart';
import '../../../splash/presentation/cubit/splash_cubit.dart';

class RegisterBody extends StatefulWidget {
  const RegisterBody({super.key});

  @override
  State<RegisterBody> createState() => _RegisterBodyState();
}

class _RegisterBodyState extends State<RegisterBody> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emilController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state){
        state.whenOrNull(
          failure: (e){
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(
                  content: Text(e.message, style: AppStyles.w500s15h100white),
                  backgroundColor: AppColors.red,
                ),
              );
          },
          success: (e){
            context.pop();
          }
        );
      },
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 22.w),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text("Create Your Account", style: AppStyles.w700s19h24white),
                  24.verticalSpace,
                  Text("Enter name", style: AppStyles.w400s15h100white70),
                  8.verticalSpace,
                  AppTextField(
                      controller: _nameController,
                      hint: "Alex Noah",
                      validator: (text) => Utils.validator(text, minLen: 2),
                  ),
                  24.verticalSpace,
                  Text("Email address", style: AppStyles.w400s15h100white70),
                  8.verticalSpace,
                  AppTextField(
                    controller: _emilController,
                    validator: (text) => Utils.emailValidator(text),
                    hint: "alexnoah@gmail.com",
                  ),
                  24.verticalSpace,
                  Text("Password", style: AppStyles.w400s15h100white70),
                  8.verticalSpace,
                  AppTextField(
                    controller: _passwordController,
                    validator: (text) => Utils.validator(text, minLen: 8, message: "Password must be at least 8 characters"),
                    hint: "**********",
                    obscureText: true,
                  ),
                  24.verticalSpace,
                  ButtonWidget(
                    isLoading: state.whenOrNull(loading: () => true) ?? false,
                    text: "Sign Up",
                    height: 60.h,
                    onPressed: () {
                      if (!_formKey.currentState!.validate()) return;
                      context.read<AuthCubit>().register(
                        email: _emilController.text,
                        password: _passwordController.text,
                        name: _nameController.text,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
