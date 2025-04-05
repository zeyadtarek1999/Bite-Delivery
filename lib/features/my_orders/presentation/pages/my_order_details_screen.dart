import 'package:bakeDelivary/features/home/presentation/widgets/order_details_widget.dart';
import 'package:bakeDelivary/features/home_layout/presentation/manager/home_layout_cubit.dart';
import 'package:bakeDelivary/features/home_layout/presentation/pages/home_layout.dart';
import 'package:bakeDelivary/features/my_orders/presentation/widgets/order_placed_section_delivery.dart';
import 'package:bakeDelivary/features/order_details/presentation/widgets/orders_placed_details.dart';
import 'package:bakeDelivary/features/order_details/presentation/widgets/order_details_summary.dart';
import 'package:bakeDelivary/features/profile/presentation/manager/profile_cubit.dart';
import 'package:bakeDelivary/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:bakeDelivary/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:bakeDelivary/features/my_orders/presentation/manager/my_orders_cubit.dart';
import 'package:bakeDelivary/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:bakeDelivary/generated/locale_keys.g.dart';

import '../../../../injection_container.dart';

class MyOrderDetailsDeliveryScreen extends StatelessWidget {
  const MyOrderDetailsDeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderId = ModalRoute.of(context)?.settings.arguments as int;

     final deliveryOrders = context.read<MyOrdersCubit>().deliveryOrders;
    final orderDetails = deliveryOrders.firstWhere((order) => order.id == orderId);

    String fullAddress = "${orderDetails.address.fullAddress}, "
        "${orderDetails.address.street.name}, "
        "${LocaleKeys.building.tr()} ${orderDetails.address.buildingNumber}, "
        "${LocaleKeys.floor.tr()} ${orderDetails.address.floor}, "
        "${LocaleKeys.apartment.tr()} ${orderDetails.address.apartmentNumber}";

    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => HomeLayout()),
              (route) => false,
        );        return false;
      },
      child: Scaffold(
        appBar: CustomAppBar(
          title: LocaleKeys.orderDetailsTitle.tr(),
          onBackPressed: () =>       Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => HomeLayout()),
                (route) => false,
          )
          ,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OrderDetailsWidget(
                latitude: double.parse(orderDetails.address.lat),
                longitude: double.parse(orderDetails.address.long),
                deliveryDetails: context.read<ProfileCubit>().profileData!.name,
                customerName: orderDetails.client.name,
                phoneNumber: orderDetails.client.phone,
                address: orderDetails.address.fullAddress,
                street: orderDetails.address.street.name,
                building: orderDetails.address.buildingNumber,
                floor: orderDetails.address.floor,
                apartment: orderDetails.address.apartmentNumber,
              ),
              SizedBox(height: 16.h),
              OrdersPlacedSectionDelivery(orderDetails: orderDetails),
              SizedBox(height: 20.h),
              OrderDetailsSummary(
                productCost: orderDetails.subtotal,
                deliveryCost: orderDetails.shipping,
              ),
              SizedBox(height: 25.h),
              orderDetails .status == 'shipped'   ?   Center(
                child: CustomElevatedButtonWidget(
                  btnWidth: 200.w,
                  btnHeight: 50.h,
                  text: LocaleKeys.delivered.tr(),
                  onPressed: () {
                    context.read<MyOrdersCubit>().completeOrder(orderId , context);
                  },
                  textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16.sp,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.completeColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ):Center(
                child: CustomElevatedButtonWidget(
                  btnWidth: 200.w,
                  btnHeight: 50.h,
                  text:  LocaleKeys.delivered.tr(),
                  onPressed: () {
                   },
                  textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16.sp,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.stroke,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
