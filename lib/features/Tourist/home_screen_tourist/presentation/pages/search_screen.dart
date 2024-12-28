import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/home_screen_tourist/presentation/manager/home_tourist_cubit.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/shared_widgets/cached_network_image_widget.dart';
import 'dart:ui' as ui;

class SearchScreenTourist extends StatelessWidget {
  const SearchScreenTourist({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeTouristCubit(),
      child: Scaffold(
        backgroundColor: AppColors.thirdTextColor,
        appBar: AppBar(
          toolbarHeight: 90.h,
          automaticallyImplyLeading: false,
          surfaceTintColor: AppColors.bgColor,
          backgroundColor: AppColors.bgColor,
          elevation: 0,
          centerTitle: true,
          title: Directionality(
            textDirection: ui.TextDirection.ltr,
            child: Row(
              children: [
                // Back Button
                IconButton(
                  icon: Assets.icons.backArrow.svg(width: 18.w, height: 18.w),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                Directionality(
                  textDirection: ui.TextDirection.ltr,
                  child: Expanded(
                    // Search Bar
                    child: TextField(
                        textDirection:
                            EasyLocalization.of(context)!.locale.languageCode ==
                                    'ar'
                                ? ui.TextDirection.rtl
                                : ui.TextDirection.ltr,
                        onChanged: (query) =>
                            context.read<HomeTouristCubit>().search(query),
                        decoration: InputDecoration(
                          hintText: '',
                          hintStyle: TextStyle(
                            color: AppColors.white,
                          ),
                          prefixIcon: EasyLocalization.of(context)!
                                      .locale
                                      .languageCode ==
                                  'ar'
                              ? IconButton(
                                  icon: Icon(
                                    Icons.close,
                                    color: AppColors.secondColor,
                                    size: 18.sp,
                                  ),
                                  onPressed: () {
                                    context.read<HomeTouristCubit>().search('');
                                  },
                                )
                              : null,
                          suffixIcon: EasyLocalization.of(context)!
                                      .locale
                                      .languageCode ==
                                  'ar'
                              ? null
                              : IconButton(
                                  icon: Icon(
                                    Icons.close,
                                    color: AppColors.secondColor,
                                    size: 18.sp,
                                  ),
                                  onPressed: () {
                                    context.read<HomeTouristCubit>().search('');
                                  },
                                ),
                          filled: true,
                          fillColor: AppColors.darkGrey,
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 12.h, horizontal: 12.h),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(19.r),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: AppColors.white)),
                  ),
                ),
              ],
            ),
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: BlocBuilder<HomeTouristCubit, HomeTouristState>(
                builder: (context, state) {
                  return ListView.separated(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    itemCount: state.places.length,
                    separatorBuilder: (context, index) => Divider(
                      height: 12.h,
                      color: Colors.grey[500],
                    ),
                    itemBuilder: (context, index) {
                      final place = state.places[index];
                      return ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: CachedNetworkImageWidget(
                            url: place['image']!,
                            width: 70.w,
                            height: 50.h,
                            radius: 8.r,
                          ),
                        ),
                        title: Text(
                          place['title']!,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        onTap: () {
                          // Handle list item tap (e.g., navigate to details screen)
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
