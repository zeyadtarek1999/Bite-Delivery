import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/plan_section_widget.dart';
import 'package:satourz/features/reservation_tourist/presentation/widgets/reservation_card_widget.dart';
import '../../../../gen/assets.gen.dart';

class SectionContainerWidget extends StatelessWidget {
  final String title;
  final List<Map<String, dynamic>> reservations;
  final void Function() onDetailsPressed;

  const SectionContainerWidget({
    super.key,
    required this.title,
    required this.reservations,
    required this.onDetailsPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: title,
      svgIcon: 'assets/icons/reviews.svg',
      showViewAll: false,
      circularBorder: true,
      child: ListView.builder(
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
            onDetailsPressed: onDetailsPressed, // Passed from the constructor
          );
        },
      ),
    );
  }
}
