import 'package:flutter/material.dart';
import 'package:joy_bor/core/shared/app_scaffold.dart';
import 'package:joy_bor/features/home/presentation/widgets/home_body.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
        child: SafeArea(child: HomeBody()),
    );
  }
}
