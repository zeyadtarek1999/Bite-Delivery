import 'package:flutter/material.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/widget/plan_section_widget.dart';
import 'package:satourz/features/Tourist/reservation_tourist/presentation/widgets/reservation_card_widget.dart';
import 'package:satourz/features/guide/trips_quide/presentation/widgets/trip_card_widget.dart';

class TripSectionsDetails extends StatelessWidget {
  final String title;
  final List<Map<String, dynamic>> reservations;
  final void Function() onDetailsPressed;

  const TripSectionsDetails({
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
          return TripCardWidgetGuide(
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
