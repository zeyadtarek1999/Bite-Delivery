import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/home_screen_tourist/offer_screen_tourist/presentation/manager/offers_tourist_cubit.dart';
import 'package:satourz/injection_container.dart';
import 'package:satourz/shared_widgets/cached_network_image_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';
import '../../../../../../generated/locale_keys.g.dart';

class OffersScreenTourist extends StatelessWidget {
  const OffersScreenTourist({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<OffersTouristCubit>(),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: CustomAppBar(
          showBackArrow: true,
          title: LocaleKeys.offers.tr(),
          showLanguageButton: false,
          showTitle: true,
        ),
        body: BlocBuilder<OffersTouristCubit, OffersTouristState>(
          builder: (context, state) {
            final cubit = context.read<OffersTouristCubit>();

            return Column(
              children: [
                // Categories Tabs
                Container(
                  height: 70.h,
                  color: AppColors.bgColor,
                  alignment: Alignment.center,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(cubit.categories.length, (index) {
                        final isSelected = cubit.currentIndex == index;
                        return GestureDetector(
                          onTap: () => cubit.changeCategory(index),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12.w),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  cubit.categories[index],
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                    color: isSelected
                                        ? AppColors.mainColor
                                        : Colors.white,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                if (isSelected)
                                  Container(
                                    height: 2.h,
                                    width: 25.w,
                                    color: AppColors.mainColor,
                                  ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),

                // Grid of Places
                Expanded(
                  child: Padding(
                    padding:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                    child: GridView.builder(
                      itemCount: cubit.places.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10.w,
                        mainAxisSpacing: 10.h,
                        childAspectRatio: 0.75,
                      ),
                      itemBuilder: (context, index) {
                        final place = cubit.places[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Place Image
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10.r),
                                child: CachedNetworkImageWidget(
                                  url: place['image']!,
                                  radius: 10.r,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                              ),
                            ),
                            SizedBox(height: 5.h),

                            // Place Title
                            Text(
                              place['title']!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.black),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
