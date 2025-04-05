import 'package:bakeDelivary/config/routes/app_routes.dart';
import 'package:bakeDelivary/features/home_layout/presentation/manager/home_layout_cubit.dart';
import 'package:bakeDelivary/features/my_orders/presentation/manager/my_orders_cubit.dart';
import 'package:bakeDelivary/features/my_orders/presentation/widgets/my_order_card_wdiget.dart';
import 'package:bakeDelivary/gen/assets.gen.dart';
import 'package:bakeDelivary/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:bakeDelivary/generated/locale_keys.g.dart';
 import 'package:bakeDelivary/core/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  @override
  void initState() {
    context.read<MyOrdersCubit>().loadDeliveryOrders();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        context.read<HomeLayoutCubit>().goToHome();
        return false;
      },
      child: Scaffold(
        appBar: CustomAppBar(title: LocaleKeys.myOrders.tr() ,      onBackPressed: () =>               context.read<HomeLayoutCubit>().goToHome()
          ,
        ),


        body: BlocBuilder<MyOrdersCubit, MyOrdersState>(
          builder: (context, state) {
            if (state is DeliveryOrdersLoading) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.mainColor),
              );
            } else if (state is DeliveryOrdersLoaded) {
              final orders = state.orders;

              if (orders.isEmpty) {
                return Center(child:         Assets.images.emptyOrder.image(),
                );
              }

              return ListView.separated(
                itemCount: orders.length,
                separatorBuilder: (_, __) => SizedBox(height: 16.h),
                padding: EdgeInsets.all(16.w),
                itemBuilder: (context, index) {
                  final order = orders[index];

                  return MyOrderCardWidget(
                    text: '${LocaleKeys.order.tr()} ${order.id}',
                    subText: order.time,
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.myOrderDetailsDeliveryScreen,
                        arguments: order.id,
                      );
                    },
                  );
                },
              );
            }
            // else if (state is DeliveryOrdersError) {
            //   return Center(child: Text(state.message));
            // }
            //
            else {
              // Trigger fetch once if no state yet
              // context.read<MyOrdersCubit>().loadDeliveryOrders();
              return SizedBox(); // Or loading
            }
          },
        ),
      ),
    );
  }
}
