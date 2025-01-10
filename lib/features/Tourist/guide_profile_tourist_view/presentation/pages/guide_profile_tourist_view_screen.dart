import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/guide_profile_tourist_view/presentation/manager/guide_profile_tourist_view_cubit.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/plan_section_widget.dart';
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
                  title: 'بيانات المرشد',
                  svgIcon: 'assets/icons/profile.svg',
                  circularBorder: true,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              'العمر: 34',
                              style: TextStyle(fontSize: 18),
                            ),
                            Text(
                              'المؤهل: بكالريوس إدارة الضيافة',
                              style: TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.star, color: Colors.amber, size: 24),
                            SizedBox(width: 4),
                            Text('4.9', style: TextStyle(fontSize: 18)),
                            SizedBox(width: 4),
                            Text('(214)',
                                style: TextStyle(
                                    fontSize: 16, color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SectionContainer(
                  title: 'التقييمات',
                  svgIcon: 'assets/icons/reviews.svg',
                  showViewAll: true,
                  circularBorder: true,
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 2,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 8.0),
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              blurRadius: 5,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const CircleAvatar(
                              radius: 25,
                              backgroundImage:
                                  AssetImage('assets/profile_image.png'),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    'فواز العتيبي',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'مرشد نشيط وودود، ومتعاون لابعد حد، ملتزم بالمواعيد.',
                                    style: TextStyle(fontSize: 16),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: const [
                                Icon(Icons.star, color: Colors.amber, size: 20),
                                SizedBox(width: 4),
                                Text('5.0', style: TextStyle(fontSize: 16)),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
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
                    text: 'تأكيد الحجز',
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
