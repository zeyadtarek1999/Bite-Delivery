import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/guide_offer_card_widget.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/plan_section_widget.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/shared_widgets/delete_pop_up/delete_bottom_sheet.dart';

import '../../../../../../core/services/dotline_services.dart';

class OffersTab extends StatelessWidget {
  const OffersTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> cities = [
      'الدرعية',
      'شارع التحلية',
      'البوليفارد',
      'البوليفارد'
    ];
    final String tripDate = '9-12/01/2025';

    final List<Map<String, dynamic>> offers = [
      {
        'price': '500',
        'guideName': 'محمد السيد',
        'rating': 4.5,
        'profileImage': 'https://randomuser.me/api/portraits/men/1.jpg',
      },
      {
        'price': '700',
        'guideName': 'احمد صابر',
        'rating': 4.5,
        'profileImage': 'https://randomuser.me/api/portraits/men/2.jpg',
      },
      {
        'price': '800',
        'guideName': 'وليد اليمني',
        'rating': 4.5,
        'profileImage': 'https://randomuser.me/api/portraits/men/3.jpg',
      },
    ];

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 9.0.h),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Trip Section
          SectionContainer(
            showIcon: false,
            circularBorder: true,
            title: LocaleKeys.trip.tr(),
            svgIcon: 'assets/icons/calendar.svg',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.destinations.tr(),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.hintColor,
                  ),
                ),
                SizedBox(height: 8.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // City Connections using Wrap
                    Expanded(
                      child: DotLineService.buildCityConnections(cities, context),
                    ),
                    // Delete Icon
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0.w),
                      child: GestureDetector(
                        onTap: () {
                          showDeleteConfirmationBottomSheet(
                            context: context,
                            confirmationMessage:
                            LocaleKeys.delete_trip_confirmation.tr(),
                            onDelete: () {
                              log("Trip deleted!");
                            },
                          );
                        },
                        child: Assets.icons.delete.svg(),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Text(
                  LocaleKeys.trip_date.tr(),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.hintColor,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  tripDate,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          // Offers Section
          SectionContainer(
            showIcon: false,
            title: LocaleKeys.offers.tr(),
            svgIcon: 'assets/icons/guide.svg',
            child: Column(
              children: offers.map((offer) {
                return GuideOfferCard(
                  price: offer['price'],
                  guideName: offer['guideName'],
                  rating: offer['rating'],
                  profileImage: offer['profileImage'],
                  onAccept: () {},
                  onReject: () {},
                );
              }).toList(),
            ),
          ),
          // Bottom Padding
          SizedBox(height: 80.h),
        ],
      ),
    );
  }
}
