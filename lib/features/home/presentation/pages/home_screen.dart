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
import 'package:bakeDelivary/features/profile/presentation/manager/profile_cubit.dart';
import 'package:bakeDelivary/shared_widgets/buttons/elevated_btn_widget.dart';

import '../../../../core/app_constants/local_cache_keys.dart';
import '../../../../core/helpers/shared_prefrences.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? role;

  @override
  void initState() {
    super.initState();
    final homeCubit = getIt<HomeCubit>();
    homeCubit.fetchOrdersAccordingToRole();
    homeCubit.checkRoleAndNavigate(context);

    // Load profile
    getIt<ProfileCubit>().loadProfile();

    // Load role & fetch branches if owner
    _initRoleAndBranches();
  }

  Future<void> _initRoleAndBranches() async {
    final cachedRole = await getIt<CacheHelper>().getData(key: AppLocalCacheKey.role);
    setState(() => role = cachedRole ?? '');

    final homeCubit = getIt<HomeCubit>();

    if (role == 'owner') {
      await homeCubit.fetchOwnerBranches();
      if (homeCubit.ownerBranches.isNotEmpty) {
        homeCubit.setSelectedBranch(homeCubit.ownerBranches.first);
      }
    }
  }

  String formatDate(String date) {
    try {
      DateTime parsedDate = DateTime.parse(date);
      var formatter = DateFormat("h:mm a");
      return '${formatter.format(parsedDate)} | اليوم';
    } catch (e) {
      return 'Invalid date';
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (BuildContext context, HomeState state) {
        final homeCubit = getIt<HomeCubit>();
        final orders =  role == 'owner' ?homeCubit.processingOrders :role == 'manager' ? homeCubit.managerOrders : homeCubit.processingOrders;
        final selectedBranch = homeCubit.selectedBranch;
        final profile = getIt<ProfileCubit>().profileData;

        // Wait until everything is ready
        final isLoading = state is HomeLoading  ;

        if (isLoading) {
          return Scaffold(
            body: Center(child: CircularProgressIndicator(color: AppColors.mainColor)),
          );
        }

        if (state is HomeError) {
          return Scaffold(
            body: Center(child: Assets.images.emptyOrder.image()),
          );
        }

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UserInfoContainer(
                      userName: profile?.name ?? '',
                      role: role!,
                      selectedBranchName: role == 'owner' ? selectedBranch?.name ??'' : profile?.branchName ?? '',
                      onBranchPressed: () {
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: AppColors.containerColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                          ),
                          builder: (_) {
                            return Padding(
                              padding: EdgeInsets.all(16.r),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: homeCubit.ownerBranches.map((branch) {
                                  return ListTile(
                                    title: Text(branch.name, style: TextStyle(color: Colors.white)),
                                    onTap: () {
                                      Navigator.pop(context);
                                      homeCubit.setSelectedBranch(branch);
                                    },
                                  );
                                }).toList(),
                              ),
                            );
                          },
                        );
                      },
                      onPressed: () {
                        getIt<ProfileCubit>().logout(context);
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
                            // subText: formatDate(order.),
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.orderDetailsDelivary,
                                arguments: order.id,
                              );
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
