import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import '../core/utils/app_colors.dart';
import '../gen/assets.gen.dart';

class CachedNetworkImageWidget extends StatelessWidget {
  const CachedNetworkImageWidget({
    super.key,
    required this.url,
    this.height,
    this.width,
    required this.radius,
    this.fit = BoxFit.cover,    });

  final String url;
  final double? height;
  final double? width;
  final double radius;
  final BoxFit fit;
  @override
  Widget build(BuildContext context) {
    return url.isNotEmpty
        ? CachedNetworkImage(
      imageUrl: url,
      height: height,
      width: width,
      alignment: Alignment.center,
      imageBuilder: (context, imageProvider) {
        return Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: imageProvider, fit: fit), // Use the fit parameter
            borderRadius: BorderRadius.all(Radius.circular(radius.r)),
          ),
        );
      },
      placeholder: (context, url) {
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.all(Radius.circular(radius.r)),
            ),
          ),
        );
      },
      errorWidget: (context, url, error) {
        return Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(radius.r)),
          ),
          child: Assets.icons.error.svg(fit: BoxFit.scaleDown),
        );
      },
    )
        : Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(radius.r)),
      ),
      child: Assets.icons.error.svg(fit: BoxFit.scaleDown),
    );
  }
}
