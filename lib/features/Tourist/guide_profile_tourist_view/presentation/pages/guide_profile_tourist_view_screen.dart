import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/guide_profile_tourist_view/presentation/manager/guide_profile_tourist_view_cubit.dart';
import 'package:satourz/features/Tourist/guide_profile_tourist_view/presentation/widgets/review_card_widget.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/plan_section_widget.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/injection_container.dart';
import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:satourz/shared_widgets/cached_network_image_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';

class GuideProfileScreen extends StatelessWidget {
  const GuideProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<GuideProfileTouristViewCubit>(),
      child: Scaffold(
        backgroundColor: AppColors.thirdTextColor,
        appBar: CustomAppBar(
          showBackArrow: true,
          title: 'محمد السيد',
          showLanguageButton: false,
          showTitle: true,
        ),
        body: BlocBuilder<GuideProfileTouristViewCubit,
            GuideProfileTouristViewState>(
          builder: (context, state) {
            return ListView(
              padding: EdgeInsets.zero,
              children: [
                CachedNetworkImageWidget(
                  url: 'https://randomuser.me/api/portraits/men/1.jpg',
                  height: 205.h,
                  width: double.infinity,
                  radius: 0.r,
                  fit: BoxFit.fill,
                ),
                const SizedBox(height: 16),
                SectionContainer(
                  showIcon: false,
                  title: LocaleKeys.guide_profile.tr(),
                  svgIcon: 'assets/icons/profile.svg',
                  circularBorder: true,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // First Row: Age
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Text(
                                  LocaleKeys.age.tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.black,
                                  ),
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  LocaleKeys.age_value.tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                    fontSize: 16.sp,
                                    color: AppColors.black,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  LocaleKeys.reviews_count.tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                    fontSize: 14.sp,
                                    color: AppColors.lineColor,
                                  ),
                                ),
                                Icon(Icons.star,
                                    color: Colors.amber, size: 20.w),
                                SizedBox(width: 4.w),
                                Text(
                                  LocaleKeys.rating.tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.black,
                                  ),
                                ),
                                SizedBox(width: 4.w),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        // Second Row: Qualification
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Text(
                                  LocaleKeys.qualification.tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.black,
                                  ),
                                ),
                                SizedBox(
                                  width: 4.w,
                                ),
                                Text(
                                  LocaleKeys.qualification_value.tr(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                    fontSize: 16.sp,
                                    color: AppColors.lineColor,
                                  ),
                                ),
                              ],
                            ),
                            Assets.icons.chatIcon.svg()
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SectionContainer(
                  onViewAll: () {
                    Navigator.pushNamed(
                        context, AppRoutes.allReviewsTouristScreen);
                  },
                  title: LocaleKeys.reviews.tr(),
                  svgIcon: 'assets/icons/reviews.svg',
                  showViewAll: true,
                  circularBorder: true,
                  child: SizedBox(
                    height: 180.h,
                    width: double.infinity,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return ReviewCard(
                          profileImageUrl:
                          'https://randomuser.me/api/portraits/men/$index.jpg',
                          reviewerName: 'فواز العتيبي',
                          reviewText:
                          'مرشد نشيط وودود، ومتعاون لابعد حد، ملتزم بالمواعيد.',
                          rating: 5.0,
                        );
                      },
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                  ),
                  padding:
                  EdgeInsets.symmetric(vertical: 40.h, horizontal: 20.w),
                  child: CustomElevatedButtonWidget(
                    btnWidth: double.infinity,
                    btnHeight: 50.h,
                    text: LocaleKeys.confirm_booking.tr(),
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.mainColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            );
          },
        ),
      ),
    );
  }
}
