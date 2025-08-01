import 'package:bakeDelivary/core/utils/app_colors.dart';
import 'package:bakeDelivary/gen/assets.gen.dart';
import 'package:bakeDelivary/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../order_details/presentation/pages/show_in_map_screen.dart';

class OrderDetailsWidget extends StatelessWidget {
  final String customerName;
  final String deliveryDetails;
  final String phoneNumber;
  final int orderId;
  final String address;
  final String street;
  final String building;
  final String floor;
  final String apartment;
  final double latitude;   
  final double longitude;

  const OrderDetailsWidget({
    Key? key,
    required this.customerName,
    required this.orderId,
    required this.deliveryDetails,
    required this.phoneNumber,
    required this.address,
    required this.street,
    required this.building,
    required this.floor,
    required this.apartment,
    required this.latitude,  
    required this.longitude, 
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Future<void> _makePhoneCall(String phoneNumber) async {
      final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber.replaceAll(' ', ''));

      var status = await Permission.phone.status;
      if (!status.isGranted) {
        status = await Permission.phone.request();
      }

      if (status.isGranted && await canLaunchUrl(phoneUri)) {
        await launchUrl(phoneUri, mode: LaunchMode.externalApplication);
      } else {
        debugPrint("❌ Cannot launch phone dialer or permission denied");
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Assets.icons.profileIcon.svg(
              colorFilter: ColorFilter.mode(AppColors.mainColor, BlendMode.srcIn),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                customerName,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.mainTextColor,
                  fontSize: 14.sp,
                ),
              ),
            ),
            const Spacer(),
            Assets.icons.phoneIcon.svg(),
            SizedBox(width: 8.w),
            GestureDetector(
              onTap: () async {
                _makePhoneCall(phoneNumber);
              },
              child: Text(
                phoneNumber,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  decoration: TextDecoration.underline,
                  fontWeight: FontWeight.w400,
                  color: AppColors.mainTextColor,
                  fontSize: 14.sp,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 15.h),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              flex: 3,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Assets.icons.location.svg(),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MapScreen(latitude:latitude , longitude:longitude ),
                          ),
                        );
                      },
                      child: Text(
                        '$address, $street, ${LocaleKeys.building.tr()} $building, ${LocaleKeys.floor.tr()} $floor, ${LocaleKeys.apartment.tr()} $apartment',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppColors.mainTextColor,
                          fontSize: 14.sp,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              flex: 2,
              child: Row(
                children: [
                  Assets.icons.delivary.svg(),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      deliveryDetails,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppColors.mainTextColor,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
