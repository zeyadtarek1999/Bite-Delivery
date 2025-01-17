import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/guide_profile_tourist_view/presentation/manager/guide_profile_tourist_view_cubit.dart';
import 'package:satourz/features/Tourist/guide_profile_tourist_view/presentation/widgets/review_card_widget.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/plan_section_widget.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/injection_container.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';

class AllReviewsTouristScreen extends StatelessWidget {
  const AllReviewsTouristScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var itemCount = 2;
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
                SizedBox(height: 8.h),
                SectionContainer(
                  title: 'التقييمات',
                  svgIcon: 'assets/icons/reviews.svg',
                  showViewAll: false,
                  circularBorder: false,
                  child: itemCount == 0
                      ? ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: MediaQuery.of(context).size.height * 0.8,
                    ),
                    child: Center(
                      child: Assets.images.emptyImage.svg(
                        fit: BoxFit.contain,
                      ),
                    ),
                  )
                      : SizedBox(
                    width: double.infinity,
                    child: ListView.builder(
                      shrinkWrap: true,
                      primary: false,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          child: ReviewCard(
                            profileImageUrl:
                            'https://randomuser.me/api/portraits/men/$index.jpg',
                            reviewerName: 'فواز العتيبي',
                            reviewText:
                            'مرشد نشيط وودود، ومتعاون لابعد حد، ملتزم بالمواعيد.',
                            rating: 5.0,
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
      ),
    );
  }
}
