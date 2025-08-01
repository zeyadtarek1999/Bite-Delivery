import 'package:bakeDelivary/features/my_orders/domain/entities/my_order_delivery_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakeDelivary/core/utils/app_colors.dart';
import 'package:bakeDelivary/gen/assets.gen.dart';
import 'package:bakeDelivary/generated/locale_keys.g.dart';
import 'package:bakeDelivary/shared_widgets/cached_network_image_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../home/domain/entities/all_product_entity.dart';

class OrdersPlacedSectionDelivery extends StatelessWidget {
  final OrderDetailsEntity orderDetails;

  const OrdersPlacedSectionDelivery({super.key, required this.orderDetails});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(
          color: AppColors.stroke,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: orderDetails.products!.length,
            separatorBuilder: (_, __) => Divider(
              color: AppColors.stroke,
              thickness: 1,
            ),
            itemBuilder: (context, index) {
              final product = orderDetails.products![index];

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                child: Row(
                  children: [
                    CachedNetworkImageWidget(
                      url: product.image,
                      height: 39.w,
                      width: 59.w,
                      radius: 8.w,
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name??'',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.mainTextColor,
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'x ${product.quantity}',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.mainTextColor.withOpacity(0.7),
                              fontWeight: FontWeight.w300,
                              fontSize: 13.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${product.price?.toStringAsFixed(2)} ${LocaleKeys.minimumOrderCurrency.tr()}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.mainTextColor,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
