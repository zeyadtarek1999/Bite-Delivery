import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakeDelivary/core/utils/app_colors.dart';
import 'package:bakeDelivary/gen/assets.gen.dart';
import 'package:bakeDelivary/generated/locale_keys.g.dart';
import 'package:bakeDelivary/shared_widgets/cached_network_image_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../home/domain/entities/all_product_entity.dart';
import '../../../home/domain/entities/process_order_entity.dart';
import '../manager/order_details_cubit.dart';
import 'package:bakeDelivary/features/cart/domain/entities/order_entity.dart';
import 'package:intl/intl.dart';

class OrdersPlacedSection extends StatelessWidget {
  final OrderDetailsEntity orderDetails;

  const OrdersPlacedSection({required this.orderDetails});

  @override
  Widget build(BuildContext context) {
    String formattedTime = DateFormat('h:mm a').format(DateTime.now());

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(
          color: AppColors.stroke, // Border color
          width: 1 , // Border width
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ListView for displaying products in the order
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: orderDetails.products?.length,
            itemBuilder: (context, index) {
              final order = orderDetails.products?[index];

              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    child: Row(
                      children: [
                        CachedNetworkImageWidget(
                          url: order?.image,
                          height: 39.w,
                          width: 59.w,
                          radius: 8.w,
                        ),
                        SizedBox(width: 10.w),

                        // Display product name and quantity
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Flexible(
                                flex: 3,
                                child: Text(
                                  order!.name ??'',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.mainTextColor,
                                    fontWeight: FontWeight.w300,
                                    fontSize: 14.sp,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Flexible(
                                flex: 1,
                                child: Text(
                                  'x ${order.quantity}',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.mainTextColor,
                                    fontWeight: FontWeight.w300,
                                    fontSize: 14.sp,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Display product price
                        Text(
                          '${order.price} ${LocaleKeys.minimumOrderCurrency.tr()}',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.mainTextColor,
                            fontWeight: FontWeight.w300,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Full-width Divider between products
                  if (index != orderDetails.products!.length - 1)
                    Divider(
                      color: AppColors.stroke, 
                      thickness: 1,
                      indent: 0, // Full width
                      endIndent: 0, // Full width
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
