import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:joy_bor/core/constants/app_colors.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_styles.dart';

class MainBottomBar extends StatelessWidget {
  const MainBottomBar({super.key, required this.currentIndex});

  final ValueNotifier<int> currentIndex;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: currentIndex,
      builder: (context, value, child) {
        return ColoredBox(
          color: AppColors.black30,
          child: SizedBox(
            height: 80.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 11.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildItem(
                      index: 0,
                      icon: AppIcons.home,
                      title: "Home",
                    ),
                  ),
                  Expanded(
                    child: _buildItem(
                      index: 1,
                      icon: AppIcons.map,
                      title: "Map",
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => currentIndex.value = 2,
                      child: SvgPicture.asset(
                        AppIcons.microphone,
                        height: 44.h,
                      ),
                    ),
                  ),
                  Expanded(
                    child: _buildItem(
                      index: 3,
                      icon: AppIcons.home,
                      title: "Wishlist",
                    ),
                  ),
                  Expanded(
                    child: _buildItem(
                      index: 4,
                      icon: AppIcons.settings,
                      title: "Settings",
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildItem({
    required int index,
    required String icon,
    required String title,
  }) {
    final isSelected = currentIndex.value == index;
    return GestureDetector(
      onTap: () {
        currentIndex.value = index;
      },
      child: ColoredBox(
        color: Colors.transparent,
        child: Column(
          spacing: 4.h,
          children: [
            SvgPicture.asset(
              icon,
              color: isSelected ? Colors.white : Colors.white70,
              height: 24.h,
              width: 24.h,
            ),
            Text(title, style: AppStyles.w400s11h100white70),
          ],
        ),
      ),
    );
  }
}
