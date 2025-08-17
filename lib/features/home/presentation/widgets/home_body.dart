import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:joy_bor/core/constants/app_colors.dart';
import 'package:joy_bor/core/constants/app_icons.dart';
import 'package:joy_bor/core/constants/app_styles.dart';
import 'package:joy_bor/core/shared/app_textfield.dart';
import 'package:joy_bor/core/shared/button_widget.dart';
import 'package:joy_bor/core/shared/custom_circular_button.dart';
import 'package:joy_bor/core/utils/utils.dart';
import 'package:joy_bor/features/home/presentation/cubits/categories_cubit/categories_cubit.dart';

class HomeBody extends StatefulWidget {
  const HomeBody({super.key});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  @override
  void initState() {
    context.read<CategoriesCubit>().getCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 22.w),
      child: CustomScrollView(
        clipBehavior: Clip.none,
        slivers: [
          SliverToBoxAdapter(
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Plan Your\nPerfect Trip",
                    style: AppStyles.w600s28h145white,
                  ),
                ),
                CustomCircularButton(icon: AppIcons.notification, onTap: () {}),
              ],
            ),
          ),
          SliverToBoxAdapter(child: 28.verticalSpace),
          SliverToBoxAdapter(
            child: AppTextField(
              fillColor: AppColors.white8,
              prefixIcon: Icon(CupertinoIcons.search, color: AppColors.white),
              suffixIcon: Padding(
                padding: EdgeInsets.all(8.0.r),
                child: GestureDetector(
                  onTap: () {},
                  child: SizedBox(
                    height: 45.r,
                    width: 45.r,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        color: AppColors.cxFFD700,
                      ),
                      child: Center(
                        child: SvgPicture.asset(AppIcons.filter, height: 20.h),
                      ),
                    ),
                  ),
                ),
              ),
              hint: "Search",
            ),
          ),
          SliverToBoxAdapter(child: 22.verticalSpace),
          SliverToBoxAdapter(
            child: BlocBuilder<CategoriesCubit, CategoriesState>(
              builder: (context, state) {
                return state.when(
                  loading: () => SizedBox(),
                  success: (success){
                    final lang = Utils.getLanguage();
                    return SizedBox(
                      height: 48.h,
                      child: ListView.separated(
                        clipBehavior: Clip.none,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index){
                          final data = success[index];
                          return ButtonWidget(
                            color: index == 0
                                ? AppColors.cxF2BB2E
                                : AppColors.white26,
                            style: AppStyles.w500s15h100white.copyWith(
                              color: index != 0 ? AppColors.gray : AppColors.cx000206,
                            ),
                            height: 48.h,
                            padding: EdgeInsets.symmetric(horizontal: 12.w),
                            icon: Image.network(
                              data.icon ?? "",
                              height: 24.h,
                              width: 24.w,
                              errorBuilder: (context, error, stackTrace) => const SizedBox(),
                              color: index == 0 ? AppColors.cx000206 : AppColors.gray,
                            ),
                            text: (lang == "uz" ? data.nameUz : data.nameRu) ?? "",
                            onPressed: () {},
                          );
                        },
                        separatorBuilder: (context, index) => 16.horizontalSpace,
                        itemCount: success.length,
                      ),
                    );
                  },
                  failure: (_) => SizedBox(),
                );
              },
            ),
          ),
          SliverToBoxAdapter(child: 22.verticalSpace),
          SliverGrid(
            delegate: SliverChildBuilderDelegate((index, context) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: AppColors.white8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Image.network(
                          "https://i.ytimg.com/vi/Zd-twnYz2tE/maxresdefault.jpg",
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 6.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              "Switzerland",
                              style: AppStyles.w400s14h100white,
                            ),
                            Row(
                              children: [
                                Icon(Icons.location_on, color: AppColors.white),
                                4.horizontalSpace,
                                Text("12", style: AppStyles.w400s14h100white),
                                Spacer(),
                                Icon(Icons.star, color: AppColors.cxFFD700),
                                4.horizontalSpace,
                                Text(
                                  "5.0",
                                  style: AppStyles.w400s14h100white70,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16.w,
              mainAxisSpacing: 16.w,
              childAspectRatio: 177 / 214,
            ),
          ),
        ],
      ),
    );
  }
}
