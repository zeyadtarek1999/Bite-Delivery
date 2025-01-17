import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/shared_widgets/cached_network_image_widget.dart';

class ReviewCard extends StatelessWidget {
  final String profileImageUrl;
  final String reviewerName;
  final String reviewText;
  final double rating;

  const ReviewCard({
    super.key,
    required this.profileImageUrl,
    required this.reviewerName,
    required this.reviewText,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 370.w,
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.lineColor, width: 1.0),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Review text
          Padding(
            padding: EdgeInsets.all(12.0.w),
            child: Text(
              reviewText,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.black, fontWeight: FontWeight.w400),
            ),
          ),
          // Star rating
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.0.w),
            child: Row(
              children: List.generate(5, (index) {
                return Icon(
                  index < rating ? Icons.star : Icons.star_border,
                  color: AppColors.darkYellow,
                  size: 15.w,
                );
              }),
            ),
          ),
          SizedBox(height: 8.h),
          Divider(color: AppColors.lineColor),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.0.w),
            child: Row(
              children: [
                CachedNetworkImageWidget(
                  url: profileImageUrl,
                  height: 40.r,
                  width: 40.r,
                  radius: 20.r,
                  fit: BoxFit.cover,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    reviewerName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.black, fontWeight: FontWeight.w400),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h
          ),
        ],
      ),
    );
  }
}
