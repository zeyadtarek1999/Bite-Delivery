import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:satourz/core/utils/app_colors.dart';
 import 'package:satourz/features/Tourist/offer_screen_tourist/presentation/manager/offers_tourist_cubit.dart';
import 'package:satourz/features/Tourist/offer_screen_tourist/presentation/widgets/bullet_list_widget.dart';
import 'package:satourz/features/Tourist/offer_screen_tourist/presentation/widgets/section_title_widget.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/shared_widgets/cached_network_image_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';

class OfferDetailsScreen extends StatelessWidget {
  const OfferDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OffersTouristCubit(),
      child: Scaffold(
        backgroundColor: AppColors.thirdTextColor,
        appBar: CustomAppBar(
          showBackArrow: true,
          title: LocaleKeys.offers.tr(),
          showLanguageButton: false,
          showTitle: true,
        ),
        body: BlocBuilder<OffersTouristCubit, OffersTouristState>(
          builder: (context, state) {
            final cubit = context.read<OffersTouristCubit>();
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image Carousel Section
                  Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      SizedBox(
                        height: 205.h,
                        child: PageView.builder(
                          itemCount: cubit.imageUrls.length,
                          onPageChanged: cubit.changePage,
                          itemBuilder: (context, index) {
                            return CachedNetworkImageWidget(
                              url: cubit.imageUrls[index],
                              height: 200.h,
                              width: double.infinity,
                              radius: 0,
                            );
                          },
                        ),
                      ),
                      // Dot Indicator
                      Positioned(
                        bottom: 8.h,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(cubit.imageUrls.length, (index) {
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: EdgeInsets.symmetric(horizontal: 4.w),
                              height: 11.r,
                              width: cubit.currentPage == index ? 11.r : 11.r,
                              decoration: BoxDecoration(
                                color: cubit.currentPage == index
                                    ? AppColors.mainColor
                                    : AppColors.secondColor,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),

                  // Description Section
                  SizedBox(height: 10.h),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16.r),
                        topRight: Radius.circular(16.r),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 12.0.h, left: 12.w, right: 12.w),
                          child: SectionTitle(title: 'وصف المكان'),
                        ),
                        Divider(
                          color: AppColors.lineColor,
                        ),
                        SizedBox(height: 8.h),
                        Padding(
                          padding: EdgeInsets.only(left: 12.w, right: 12.w),
                          child: Text(
                            'بوليفارد الرياض هو وجهة تسوق وتسلية شهيرة في الرياض. يضم العديد من المحلات التجارية والمطاعم والمقاهي، بالإضافة إلى نافورة موسيقية وحديقة. يعتبر البوليفارد مكانًا رائعًا لقضاء وقت ممتع مع الأصدقاء والعائلة.',
                            style: Theme.of(context).textTheme.bodyMedium,
                            textAlign: TextAlign.justify,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Divider(
                          color: Colors.grey[200],
                          thickness: 10.h,
                        ),

                        // Activities Section
                        SizedBox(height: 16.h),
                        Padding(
                          padding: EdgeInsets.only(left: 12.w, right: 12.w),
                          child: SectionTitle(title: 'أنشطة المكان'),
                        ),
                        Divider(
                          color: AppColors.lineColor,
                        ),
                        SizedBox(height: 8.h),
                        Padding(
                          padding: EdgeInsets.only(left: 12.w, right: 12.w),
                          child: BulletList(
                            items: [
                              'تسوق في المحلات التجارية المتنوعة.',
                              'تناول الطعام في أحد المطاعم أو المقاهي.',
                              'استمتع بالنافورة الموسيقية.',
                              'اذهب في نزهة في الحديقة.',
                              'شاهد عرضًا في مسرح البوليفارد.',
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Divider(
                          color: Colors.grey[200],
                          thickness: 10.h,
                        ),

                        // Additional Information Section
                        SizedBox(height: 16.h),
                        Padding(
                          padding: EdgeInsets.only(left: 12.w, right: 12.w),
                          child: SectionTitle(title: 'معلومات إضافية'),
                        ),
                        Divider(
                          color: AppColors.lineColor,
                        ),
                        SizedBox(height: 8.h),
                        Padding(
                          padding: EdgeInsets.only(left: 12.w, right: 12.w),
                          child: BulletList(
                            items: [
                              'البوليفارد مفتوح من الساعة 10 صباحًا إلى 12 صباحًا يوميًا.',
                              'يوفر المواقف العامة مجانًا.',
                              'الدخول مجاني لجميع الزوار.',
                              'يتوفر الوصول إلى العديد من المحلات التجارية والمطاعم.',
                            ],
                          ),
                        ),
                        SizedBox(height: 30.h),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
