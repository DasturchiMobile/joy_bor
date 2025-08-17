import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:joy_bor/core/di/di.dart';
import 'package:joy_bor/core/shared/app_scaffold.dart';
import 'package:joy_bor/features/auth/presentation/cubits/auth_cubit/auth_cubit.dart';
import 'package:joy_bor/features/auth/presentation/widgets/register_body.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthCubit>(),
      child: AppScaffold(
        child: RegisterBody(),
      ),
    );
  }
}