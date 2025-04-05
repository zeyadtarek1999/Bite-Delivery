import 'package:bakeDelivary/features/home/presentation/manager/home_cubit.dart';
import 'package:bakeDelivary/features/home/presentation/widgets/order_details_widget.dart';
 import 'package:bakeDelivary/features/order_details/presentation/widgets/order_address_delivery_details.dart';
import 'package:bakeDelivary/features/order_details/presentation/widgets/order_tracking_details.dart';
import 'package:bakeDelivary/features/order_details/presentation/widgets/orders_placed_details.dart';
import 'package:bakeDelivary/features/profile/presentation/manager/profile_cubit.dart';
import 'package:bakeDelivary/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakeDelivary/core/utils/app_colors.dart';
import 'package:bakeDelivary/features/cart/presentation/manager/cart_cubit.dart';
import 'package:bakeDelivary/features/order_details/presentation/manager/order_details_cubit.dart';
import 'package:bakeDelivary/injection_container.dart';
import 'package:bakeDelivary/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:bakeDelivary/generated/locale_keys.g.dart';
import '../../../order_details/presentation/widgets/order_details_summary.dart';
import 'package:bakeDelivary/features/home/domain/entities/process_order_entity.dart';

import 'package:bakeDelivary/features/home/presentation/manager/home_cubit.dart';
import 'package:bakeDelivary/features/order_details/presentation/widgets/order_details_summary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakeDelivary/core/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bakeDelivary/generated/locale_keys.g.dart';
import 'package:bakeDelivary/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:bakeDelivary/features/home/domain/entities/process_order_entity.dart';

class OrderDetailsDelivary extends StatelessWidget {
  const OrderDetailsDelivary({super.key});

  @override
  Widget build(BuildContext context) {
    final orderId = ModalRoute.of(context)?.settings.arguments as int;
    final processingOrders = context.read<HomeCubit>().processingOrders;
    final orderDetails = processingOrders.firstWhere((order) => order.id == orderId);

    String fullAddress = "${orderDetails.address.fullAddress}, "
        "${orderDetails.address.street.name}, "
        "${LocaleKeys.building.tr()} ${orderDetails.address.buildingNumber}, "
        "${LocaleKeys.floor.tr()} ${orderDetails.address.floor}, "
        "${LocaleKeys.apartment.tr()} ${orderDetails.address.apartmentNumber}";

    String customerName = orderDetails.client.name;
    String phoneNumber = orderDetails.client.phone;
    String address = orderDetails.address.fullAddress;
    String street = orderDetails.address.street.name;
    String building = orderDetails.address.buildingNumber;
    String floor = orderDetails.address.floor;
    String apartment = orderDetails.address.apartmentNumber;

    return Scaffold(
      appBar: CustomAppBar(
        title: LocaleKeys.orderDetailsTitle.tr(),
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OrderDetailsWidget(latitude: orderDetails.address.lat,longitude: orderDetails.address.long,
              deliveryDetails: getIt<ProfileCubit>().profileData!.name,
              customerName: customerName,
              phoneNumber: phoneNumber,
              address: address,
              street: street,
              building: building,
              floor: floor,
              apartment: apartment,
            ),
            SizedBox(height: 16.h),
            OrdersPlacedSection(orderDetails: orderDetails),
            SizedBox(height: 20.h),
            OrderDetailsSummary(
              productCost: orderDetails.subtotal,
              deliveryCost: orderDetails.shipping,
            ),
            SizedBox(height: 25.h),
            Center(
              child: CustomElevatedButtonWidget(
                btnWidth: 200.w,
                btnHeight: 50.h,
                text: LocaleKeys.start_delivery.tr(),
                onPressed: () {
                  // Trigger the update order status to shipped
                  context.read<HomeCubit>().updateOrderStatusToShipped(orderId ,context);
                },
                textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
