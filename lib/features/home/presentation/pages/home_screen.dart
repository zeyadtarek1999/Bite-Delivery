import 'package:bakeDelivary/config/routes/app_routes.dart';
import 'package:bakeDelivary/core/utils/app_colors.dart';
import 'package:bakeDelivary/features/home/presentation/widgets/order_cart_widget.dart';
import 'package:bakeDelivary/features/home/presentation/widgets/user_info_contianer.dart';
import 'package:bakeDelivary/gen/assets.gen.dart';
import 'package:bakeDelivary/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bakeDelivary/injection_container.dart';
import 'package:bakeDelivary/features/home/presentation/manager/home_cubit.dart';
import 'package:bakeDelivary/features/profile/presentation/manager/profile_cubit.dart'; // Import ProfileCubit
import 'package:bakeDelivary/shared_widgets/buttons/elevated_btn_widget.dart'; // Import your ElevatedButton Widget

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final homeCubit = getIt<HomeCubit>();
    homeCubit
        .fetchProcessingOrders(); // Fetch processing orders when the screen is loaded
    homeCubit.checkRoleAndNavigate(context); // Ensure role check

    getIt<ProfileCubit>().loadProfile();
  }

  String formatDate(String date) {
    try {
      DateTime parsedDate =
          DateTime.parse(date); // Parse the date from the string
      var formatter = DateFormat("h:mm a"); // Format it to match "9:41 م"
      String formattedTime = formatter.format(parsedDate);
      return '$formattedTime | اليوم';
    } catch (e) {
      return 'Invalid date';
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (BuildContext context, HomeState state) {
        if (state is HomeLoading) {
          return Scaffold(
            body: Center(child: CircularProgressIndicator(color: AppColors.mainColor,)),
          );
        }
        if (state is HomeError) {
          return Scaffold(
            body: Center(child: Assets.images.emptyOrder.image()),
          );
        }


        // Get profile information

        // Here you can get the orders from processingOrders list
        final homeCubit = getIt<HomeCubit>();
        final orders = homeCubit.processingOrders; // Use the fetched orders


        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment:   CrossAxisAlignment.start,
                   children: <Widget>[
                    BlocBuilder<ProfileCubit, ProfileState>(
                      builder: (context, state) {
                        final profile = getIt<ProfileCubit>().profileData;
                        return state is ProfileLoading
                            ? Center(child: CircularProgressIndicator(color: AppColors.mainColor))
                            : UserInfoContainer(
                          userName: profile!.name,
                          branchInfo: "فرع المقاصف، حدائق حلوان",
                          onPressed: () {
                            getIt<ProfileCubit>().logout(context);
                          },
                        );
                      },
                    ),
                    SizedBox(height: 20.h),

                     if (orders.isEmpty)
                      Center(child: Assets.images.emptyOrder.image())
                    else
                      ListView.separated(
                        separatorBuilder: (context, index) => SizedBox(height: 20.h),
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: orders.length,
                        itemBuilder: (context, index) {
                          final order = orders[index];
                          return OrderCartWidget(
                            text: '${LocaleKeys.order.tr()} ${order.id}',
                            subText: formatDate(order.createdAt),
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.orderDetailsDelivary,
                                arguments: order.id,
                              );
                              print("Order ${order.id} details");
                            },
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
