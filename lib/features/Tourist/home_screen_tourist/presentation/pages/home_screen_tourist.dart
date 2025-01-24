import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/home_screen_tourist/data/models/places_model.dart';
import 'package:satourz/features/Tourist/home_screen_tourist/presentation/widgets/header_widget.dart';
import 'package:satourz/features/Tourist/home_screen_tourist/presentation/widgets/places_card_widget.dart';
import 'package:satourz/features/Tourist/home_screen_tourist/presentation/widgets/trip_card_widget.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/injection_container.dart';
import 'package:satourz/features/Tourist/home_screen_tourist/presentation/manager/home_tourist_cubit.dart';

import '../widgets/sort_bottom_sheet.dart';

class HomeTouristScreen extends StatelessWidget {
  const HomeTouristScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Place> places = [
      Place(
          title: 'شارع التحلية',
          imagePath: 'https://via.placeholder.com/150/1'),
      Place(
          title: 'برج الرياض', imagePath: 'https://via.placeholder.com/150/2'),
      Place(
          title: 'البوليفارد', imagePath: 'https://via.placeholder.com/150/3'),
      Place(
          title: 'واجهة الرياض',
          imagePath: 'https://via.placeholder.com/150/4'),
      Place(
          title: 'حي السفارات', imagePath: 'https://via.placeholder.com/150/5'),
    ];
    return BlocProvider(
      create: (_) => getIt<HomeTouristCubit>(),
      child: BlocBuilder<HomeTouristCubit, HomeTouristState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.bgColor,
            body: Stack(
              children: [
                HeaderWidget(
                  name: 'أحمد',
                  address: 'الرياض، 19، الإمام سعود',
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.738,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30.r),
                        topRight: Radius.circular(30.r),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  LocaleKeys.places.tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(color: AppColors.black),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushNamed(
                                        context, AppRoutes.offersScreenTourist);
                                  },
                                  child: Text(
                                    LocaleKeys.more.tr(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                            color: AppColors.mainColor,
                                            fontWeight: FontWeight.w700),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 130.h,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: places.length,
                              itemBuilder: (context, index) {
                                final place = places[index];
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.pushNamed(
                                        context, AppRoutes.offerDetailsScreen);
                                  },
                                  child: PlaceCardWidget(
                                    title: place.title,
                                    imagePath: place.imagePath,
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 15.h),
                          Divider(
                            thickness: 12.h,
                            color: Colors.grey[200],
                          ),
                          SizedBox(height: 15.h),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(LocaleKeys.popular_trips.tr(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(color: AppColors.black)),
                                GestureDetector(
                                  onTap: () {
                                    showSortBottomSheet(context);
                                  },
                                  child: Row(
                                    children: [
                                      Text(
                                        LocaleKeys.sort_by.tr(),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: AppColors.black,
                                            ),
                                      ),
                                      SizedBox(width: 12.w),
                                      Assets.icons.filter
                                          .svg(width: 20.w, height: 20.h),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                            ),
                            child: Divider(
                              color: AppColors.thirdTextColor,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                            ),
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                                childAspectRatio: 0.96,
                              ),
                              itemCount: 4,
                              itemBuilder: (context, index) {
                                return const TripCardWidget();
                              },
                            ),
                          ),
                          SizedBox(
                            height: 100.h,
                          )
                        ],
                      ),
                    ),
                  ), // Scrollable content widget
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
