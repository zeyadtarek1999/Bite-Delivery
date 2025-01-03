import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/manager/make_your_plan_cubit.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'dart:ui' as ui;

class DestinationFilterWidget extends StatelessWidget {
  const DestinationFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();
    final isRtl = Directionality.of(context) == ui.TextDirection.rtl;

    return BlocBuilder<MakeYourPlanCubit, MakeYourPlanState>(
      builder: (context, state) {
        final cubit = context.read<MakeYourPlanCubit>();

        return Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar with Filter Icon
              Row(
                children: [
                  // Search TextField
                  Expanded(
                    child: Directionality(
                      textDirection: ui.TextDirection.ltr,
                      child: Expanded(
                        // Search Bar
                        child: TextField(
                            textDirection: EasyLocalization.of(context)!
                                        .locale
                                        .languageCode ==
                                    'ar'
                                ? ui.TextDirection.rtl
                                : ui.TextDirection.ltr,
                            onChanged: (query) {},
                            decoration: InputDecoration(
                              hintTextDirection: EasyLocalization.of(context)!
                                          .locale
                                          .languageCode ==
                                      'ar'
                                  ? ui.TextDirection.rtl
                                  : ui.TextDirection.ltr,
                              hintText: 'حدد وجهتك',
                              hintStyle: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                              color: AppColors.lineColor
                            ),
                              prefixIcon: EasyLocalization.of(context)!
                                          .locale
                                          .languageCode ==
                                      'en'
                                  ? IconButton(
                                      icon: Assets.icons.search.svg( colorFilter: ColorFilter.mode(
                                        AppColors.secTextColor,
                                        BlendMode.srcIn,
                                      ), ),
                                      onPressed: () {},
                                    )
                                  : null,
                              suffixIcon: EasyLocalization.of(context)!
                                          .locale
                                          .languageCode ==
                                      'en'
                                  ? null
                                  : IconButton(
                                icon: Assets.icons.search.svg( colorFilter: ColorFilter.mode(
                                  AppColors.secTextColor,
                                  BlendMode.srcIn,
                                ), ),
                                onPressed: () {},
                              ),
                              filled: true,
                              fillColor: AppColors.thirdTextColor,
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: 12.h, horizontal: 12.h),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15.r),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: AppColors.black)),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  IconButton(
                    onPressed: () {
                      print('Filter button pressed');
                    },
                    icon: Assets.icons.filterIcon.svg(
                      width: 45.w,
                      height: 45.h,
                    ),
                  ),

                ],
              ),
              SizedBox(height: 16.h),
              // Slider and Scrollable List within 300 height
              Row(
                children: [
                  // Slider
                  Expanded(
                    child: SizedBox(
                      height: 300.h,

                      child: Scrollbar(
                        trackVisibility: true,
                        controller: scrollController,
                        thickness: 8.w,
                        radius: Radius.circular(20.r),
                        thumbVisibility: true,
                        interactive: true,
                        child: ListView.builder(
                          controller: scrollController,
                          itemCount: cubit.filteredDestinations.length,
                          itemBuilder: (context, index) {
                            final destination =
                                cubit.filteredDestinations[index];
                            final isSelected = cubit.selectedDestinations
                                .contains(destination);

                            return CheckboxListTile(
                              contentPadding: EdgeInsets.zero,
                              controlAffinity: isRtl
                                  ? ListTileControlAffinity
                                      .leading
                                  : ListTileControlAffinity.trailing,
                              // Checkbox on the left for LTR
                              title: Text(
                                destination,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.mainTextColor,
                                    ),
                              ),
                              value: isSelected,
                              onChanged: (value) {
                                cubit.toggleDestination(destination);
                              },
                              activeColor: AppColors.mainColor,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
