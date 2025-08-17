import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:joy_bor/core/constants/app_images.dart';
import 'package:joy_bor/core/constants/app_styles.dart';
import 'package:joy_bor/features/home/presentation/pages/home_page.dart';
import 'package:joy_bor/features/main/presentation/widgets/main_bottom_bar.dart';

import '../../../../core/constants/app_icons.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final ValueNotifier<int> currentIndex = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: currentIndex,
        builder: (context, value, child) {
          return IndexedStack(
            index: value,
            children: [
              HomePage(),
              Center(child: SvgPicture.asset(AppIcons.map)),
              Center(child: SvgPicture.asset(AppIcons.microphone)),
              Center(child: SvgPicture.asset(AppIcons.heart)),
              Center(child: SvgPicture.asset(AppIcons.settings)),
            ],
          );
        }
      ),
      bottomNavigationBar: MainBottomBar(currentIndex: currentIndex),
    );
  }


}
