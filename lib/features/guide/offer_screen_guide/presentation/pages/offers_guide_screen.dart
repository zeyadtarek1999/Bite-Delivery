import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/guide/offer_screen_guide/presentation/manager/offers_guide_cubit.dart';
import 'package:satourz/features/guide/offer_screen_guide/presentation/widgets/offer_card_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';
import '../../../../../../generated/locale_keys.g.dart';

class OffersScreenGuide extends StatelessWidget {
  const OffersScreenGuide({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        showBackArrow: false,
        title: LocaleKeys.offers.tr(),
        showLanguageButton: false,
        showTitle: true,
      ),
      body: BlocBuilder<OffersGuideCubit, OffersGuideState>(
        builder: (context, state) {
          final cubit = context.read<OffersGuideCubit>();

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

              // Offer List
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                  child: ListView.builder(
                    itemCount: cubit.places.length,
                    itemBuilder: (context, index) {
                      final place = cubit.places[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 20.h),
                        child: OfferCardWidget(
                          name: place['title']!,
                          rating: place['rating'], // Dynamic rating
                          destinations: List<String>.from(place['destinations']), // Destinations in Arabic
                          participants: place['participants']!, // Participants in Arabic
                          date: place['date']!, // Date in Arabic format
                        ),
                      );
                    },
                  ),

                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
