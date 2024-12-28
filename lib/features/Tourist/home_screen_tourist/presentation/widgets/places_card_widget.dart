import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/shared_widgets/cached_network_image_widget.dart';
import '../../../../../core/utils/app_colors.dart';

class PlaceCardWidget extends StatelessWidget {
  final String title;
  final String imagePath;

  const PlaceCardWidget({
    super.key,
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: CachedNetworkImageWidget(
              url: imagePath,
              height: 100.h,
              width: 120.w,
              radius: 10.r,
            ),
          ),
          SizedBox(height: 5.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Text(
              title,
              maxLines: 1,
              textAlign: TextAlign.start,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.black),
            ),
          ),
        ],
      ),
    );
  }
}
