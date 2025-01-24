import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/config/routes/app_routes.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/guide/home_screen_guide/presentation/manager/home_guide_cubit.dart';
import 'package:satourz/features/guide/home_screen_guide/presentation/widgets/orders_card_widgets.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import 'package:satourz/injection_container.dart';
import 'package:satourz/shared_widgets/cached_network_image_widget.dart';
import 'package:easy_localization/easy_localization.dart';

class GuideHomeScreen extends StatelessWidget {
  const GuideHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    getIt<HomeGuideCubit>().loadOrders();
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                  left: 18.0.w, right: 18.0.w, bottom: 10.h, top: 25.h),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.secTextColor,
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(24.r),
                        ),
                        child: GestureDetector( onTap: (){Navigator.pushNamed(
                            context, AppRoutes.touristProfileScreen);},
                          child: CachedNetworkImageWidget(
                            url: 'https://picsum.photos/200',
                            height: 48.r,
                            width: 48.r,
                            radius: 48.r,
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        flex: 3,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final name = "أحمد العقيلي";
                            final words = name.split(" ");
                            final truncatedName = words.length > 2
                                ? "${words[0]} ${words[1]}"
                                : name;

                            return FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                truncatedName,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                      color: AppColors.secTextColor,
                                      fontSize: 24.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),
                            );
                          },
                        ),
                      ),
                      Flexible(
                        flex: 4,
                        child: BlocBuilder<HomeGuideCubit, HomeGuideState>(
                          builder: (context, state) {
                            final cubit = context.read<HomeGuideCubit>();
                            final isActive = state is HomeGuideLoaded
                                ? state.isActive
                                : false;

                            return GestureDetector(
                              onTap: cubit.toggleActivity,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    width: 8.w,
                                    height: 8.h,
                                    decoration: BoxDecoration(
                                      color: isActive
                                          ? AppColors.mainColor
                                          : AppColors.secondColor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Text(
                                    isActive
                                        ? LocaleKeys.active.tr()
                                        : LocaleKeys.inactive.tr(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: isActive
                                              ? AppColors.mainColor
                                              : AppColors.secondColor,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16.sp,
                                        ),
                                  ),
                                  SizedBox(width: 10.w),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      GestureDetector(
                          onTap: ()=>  Navigator.pushNamed(
                              context, AppRoutes.notificationScreen),

                          child: Assets.icons.notification.svg()),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            LocaleKeys.account.tr(),
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(
                                    color: AppColors.secondColor,
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w400),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          BlocBuilder<HomeGuideCubit, HomeGuideState>(
                            builder: (context, state) {
                              final cubit = context.read<HomeGuideCubit>();
                              final isTextVisible = cubit.isTextVisible;

                              return Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      cubit.toggleTextVisibility();
                                    },
                                    child: Assets.icons.eyeOutline.svg(
                                      color: isTextVisible
                                          ? AppColors.secondColor
                                          : AppColors.mainColor,
                                    ),
                                  ),
                                  SizedBox(width: 5.w),
                                  Text(
                                    isTextVisible ? "285.31 رس" : "******",
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 24.sp,
                                          color: AppColors.secTextColor,
                                        ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // Action for the button
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.mainColor,
                          padding: EdgeInsets.symmetric(
                              horizontal: 16.w, vertical: 8.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: Text(
                          LocaleKeys.withdraw.tr(),
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                  color: AppColors.white,
                                  fontSize: 17.sp,
                                  fontWeight: FontWeight.w400),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            Flexible(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24.r),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                          left: 15.0.w, right: 15.0.w, top: 15.h, bottom: 5.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            LocaleKeys.requests.tr(),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.black),
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: Text(
                              LocaleKeys.more.tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.mainColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(color: AppColors.lineColor, thickness: 1.2.h),
                    SizedBox(height: 10.h),
                    Flexible(
                      child: BlocBuilder<HomeGuideCubit, HomeGuideState>(
                        builder: (context, state) {
                          if (state is HomeGuideLoading) {
                            return const Center(
                                child: CircularProgressIndicator());
                          } else if (state is HomeGuideLoaded) {
                            if (!state.isActive) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.block,
                                      size: 80.sp,
                                      color: AppColors.secondColor
                                          .withOpacity(0.8),
                                    ),
                                    SizedBox(height: 16.h),
                                    Text(
                                      LocaleKeys.block_icon_message.tr(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.black
                                                .withOpacity(0.8),
                                          ),
                                      textAlign: TextAlign.center,
                                    ),
                                    SizedBox(height: 12.h),
                                    Text(
                                      LocaleKeys.activate_status_message.tr(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            fontSize: 14.sp,
                                            color: AppColors.secondColor,
                                          ),
                                      textAlign: TextAlign.center,
                                    ),
                                    SizedBox(height: 20.h),
                                    ElevatedButton(
                                      onPressed: () {
                                        context
                                            .read<HomeGuideCubit>()
                                            .toggleActivity(); // Toggle activity
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.mainColor,
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 24.w, vertical: 12.h),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8.r),
                                        ),
                                      ),
                                      child: Text(
                                        LocaleKeys.activate_status.tr(),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              fontSize: 14.sp,
                                              color: AppColors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }

                            return Padding(
                              padding:
                                  EdgeInsets.only(left: 15.0.w, right: 15.0.w),
                              child: ListView.builder(
                                itemCount: state.orders.length,
                                itemBuilder: (context, index) {
                                  final order = state.orders[index];
                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 15.h),
                                    child: OrderCard(
                                      name: order["name"] as String,
                                      rating: order["rating"] as double,
                                      destinations: List<String>.from(
                                          order["destinations"]
                                              as List<dynamic>),
                                      participants:
                                          order["participants"] as String,
                                      date: order["date"] as String,
                                    ),
                                  );
                                },
                              ),
                            );
                          } else {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.hourglass_empty,
                                    size: 80.sp,
                                    color: AppColors.mainColor.withOpacity(0.7),
                                  ),
                                  SizedBox(height: 16.h),
                                  Text(
                                    LocaleKeys.no_requests.tr(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.bold,
                                          color:
                                              AppColors.black.withOpacity(0.8),
                                        ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 12.h),
                                  Text(
                                    LocaleKeys.check_later.tr(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          fontSize: 14.sp,
                                          color: AppColors.secondColor,
                                        ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                      ),
                    ),
                    SizedBox(height: 70.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
