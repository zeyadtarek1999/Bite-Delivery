import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:satourz/core/utils/app_colors.dart';

class DotLineService {
  /// Method to build city connections with dots and lines
  static Widget buildCityConnections(List<String> cities, BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.start,
      spacing: 8.w, // Horizontal spacing between items
      runSpacing: 12.h, // Vertical spacing between lines
      children: List.generate(cities.length, (index) {
        final isLastCity = index == cities.length - 1;

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // City Text
            Text(
              cities[index],
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
            // Dot Line (except for the last city)
            if (!isLastCity) ...[
              SizedBox(width: 6.w),
              _buildDotLine(),
              SizedBox(width: 6.w),
            ],
          ],
        );
      }),
    );
  }

  /// Helper method to build dots and lines
  static Widget _buildDotLine() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Dot
        Container(
          width: 6.w,
          height: 6.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.mainColor,
          ),
        ),
        SizedBox(width: 4.w),
        // Dotted Line
        DottedLine(
          dashLength: 2.0,
          dashColor: AppColors.black,
          lineLength: 20.w,
        ),
        // Dot
        Container(
          width: 6.w,
          height: 6.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.mainColor,
          ),
        ),
      ],
    );
  }
}
