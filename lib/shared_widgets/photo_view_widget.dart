import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

class PhotoViewWidget extends StatelessWidget {
  final String imageUrl;
  final double? minScale;
  final double? maxScale;

   const PhotoViewWidget({
    super.key,
    required this.imageUrl,
    this.minScale,
    this.maxScale,
  });

  @override
  Widget build(BuildContext context) {
    return PhotoView(
      imageProvider: NetworkImage(imageUrl),
      minScale: minScale ?? PhotoViewComputedScale.contained,
      maxScale: maxScale ?? PhotoViewComputedScale.covered * 2.0,
    );
  }
}