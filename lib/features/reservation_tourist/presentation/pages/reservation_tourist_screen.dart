import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/guide_profile_tourist_view/presentation/manager/guide_profile_tourist_view_cubit.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/plan_section_widget.dart';
import 'package:satourz/features/reservation_tourist/presentation/widgets/reservation_card_widget.dart';
import 'package:satourz/injection_container.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';

class ReservationTouristScreen extends StatelessWidget {
  const ReservationTouristScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Example data for reservations
    final List<Map<String, dynamic>> reservationsTomorrow = [
      {
        "cities": ["الدرعية", "شارع التحلية", "البوليفارد"],
        "tripDate": "12/01/2025",
        "deleteConfirmationMessage": "هل تريد حذف هذه الرحلة؟",
        "imageUrl": "https://randomuser.me/api/portraits/men/1.jpg",
        "guideName": "محمد السيد",
      },
    ];

    final List<Map<String, dynamic>> upcomingReservations = [
      {
        "cities": ["الرياض", "شارع العليا", "النخيل مول"],
        "tripDate": "15/01/2025",
        "deleteConfirmationMessage": "هل تريد حذف هذه الرحلة؟",
        "imageUrl": "https://randomuser.me/api/portraits/men/2.jpg",
        "guideName": "خالد الشمري",
      },
    ];

    return BlocProvider(
      create: (context) => getIt<GuideProfileTouristViewCubit>(),
      child: Scaffold(
        backgroundColor: AppColors.thirdTextColor,
        appBar: CustomAppBar(
          showBackArrow: false,
          title: 'الحجوزات',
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

                // Section for "رحلة غداً"
                _buildSectionContainer(
                  context,
                  title: 'رحلة غداً',
                  reservations: reservationsTomorrow,
                  emptyMessage: 'لا توجد حجوزات',
                ),

                // Section for "الرحلات القادمةً"
                _buildSectionContainer(
                  context,
                  title: 'الرحلات القادمةً',
                  reservations: upcomingReservations,
                  emptyMessage: 'لا توجد رحلات قادمة',
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionContainer(
      BuildContext context, {
        required String title,
        required List<Map<String, dynamic>> reservations,
        required String emptyMessage,
      }) {
    return SectionContainer(
      title: title,
      svgIcon: 'assets/icons/reviews.svg',
      showViewAll: false,
      circularBorder: true,
      child: reservations.isEmpty
          ? ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: MediaQuery.of(context).size.height * 0.4,
        ),
        child: Center(
          child: Text(
            emptyMessage,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.mainColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      )
          : ListView.builder(
        shrinkWrap: true,
        primary: false,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: reservations.length,
        itemBuilder: (context, index) {
          final reservation = reservations[index];
          return ReservationCard(
            cities: reservation["cities"],
            tripDate: reservation["tripDate"],
            deleteConfirmationMessage: reservation["deleteConfirmationMessage"],
            imageUrl: reservation["imageUrl"],
            guideName: reservation["guideName"],
            onDetailsPressed: () {
              // Handle details button press
              print("Details pressed for: ${reservation["guideName"]}");
            },
          );
        },
      ),
    );
  }
}
