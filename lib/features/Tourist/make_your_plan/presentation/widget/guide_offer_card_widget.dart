import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:satourz/shared_widgets/cached_network_image_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:satourz/generated/locale_keys.g.dart';

import 'guide_proposal_bottom_sheet.dart';

class GuideOfferCard extends StatelessWidget {
  final String price;
  final String guideName;
  final double rating;
  final String profileImage;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const GuideOfferCard({
    required this.price,
    required this.guideName,
    required this.rating,
    required this.profileImage,
    required this.onAccept,
    required this.onReject,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(vertical: 8.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secTextColor, width: 1.2),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
               GestureDetector(onTap: (){

                 Navigator.pushNamed(context, AppRoutes.guideProfileScreen);

               },
                 child: CachedNetworkImageWidget(
                  url: profileImage,
                  height: 60.h,
                  width: 60.h,
                  radius: 30.r,
                               ),
               ),
              SizedBox(width: 12.w),

               Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                         GestureDetector(onTap: (){                 Navigator.pushNamed(context, AppRoutes.guideProfileScreen);
                        },
                          child: Flexible(
                            child: Text(
                              guideName,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: AppColors.black,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        // Price
                        Text(
                          '$price ${LocaleKeys.price_suffix.tr()}',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: AppColors.mainColor,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 16.sp,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          rating.toString(),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.hintColor,
                          ),
                        ),
                      ],
                    ),
                     SizedBox(height: 12.h),
                    GestureDetector(
                      onTap: () {showGuideProposalBottomSheet(context, [
                        'اليوم الأول: الدرعية، والتحلية',
                        'اليوم الثاني: البوليفارد',
                        'ويمكننا الذهاب إلى حديقة الرياض في اليوم الثاني داخل العرض',
                      ]);},
                      child: Text(
                        LocaleKeys.guide_proposal.tr(),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.mainColor,
                          fontWeight: FontWeight.w700,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.mainColor,
                          decorationThickness: 2.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

           SizedBox(height: 25.h),
          Row(
            children: [
               Expanded(
                child: CustomElevatedButtonWidget(
                  btnWidth: double.infinity,
                  btnHeight: 42.h,
                  text: LocaleKeys.accept.tr(),
                  onPressed: onAccept,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.mainColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  textStyle: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(width: 15.w),
               Expanded(
                child: CustomElevatedButtonWidget(
                  btnWidth: double.infinity,
                  btnHeight: 42.h,
                  text: LocaleKeys.reject.tr(),
                  onPressed: onReject,
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(Colors.white),
                    side: WidgetStateProperty.all(
                      BorderSide(color: AppColors.mainColor, width: 1.2),
                    ),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),
                  ),
                  textStyle: theme.textTheme.labelLarge?.copyWith(
                    color: AppColors.mainColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
