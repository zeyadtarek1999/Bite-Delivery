import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'dart:async';

import 'package:satourz/gen/assets.gen.dart';

class SuccessScreenTourist extends StatelessWidget {
  const SuccessScreenTourist({super.key});

  @override
  Widget build(BuildContext context) {
     final arguments = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
    final successMessage = arguments?['message'] ?? 'Success';
    final routeName = arguments?['route'] ?? '/';

     Future.delayed(const Duration(seconds: 2), () {
       Navigator.pushNamedAndRemoveUntil(
         context,
         routeName,
             (Route<dynamic> route) => false,
       );

     });


    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              successMessage,
              style: Theme.of(context).textTheme.headlineMedium ,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 25.h,),
            Assets.images.success.svg(height: 500.h,width: double.infinity),

          ],
        ),
      ),
    );
  }
}
