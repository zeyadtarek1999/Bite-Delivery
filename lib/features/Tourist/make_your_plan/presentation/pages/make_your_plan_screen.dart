import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/manager/make_your_plan_cubit.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/pages/make_your_plan_tabs/offers_tab.dart';
import 'package:satourz/features/Tourist/make_your_plan/presentation/pages/make_your_plan_tabs/plan_tab.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:satourz/generated/locale_keys.g.dart';

class MakeYourPlanScreen extends StatelessWidget {
  const MakeYourPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isArabic = Localizations.localeOf(context).languageCode == 'ar';
    context.read<MakeYourPlanCubit>().switchTab(0);

    return BlocConsumer<MakeYourPlanCubit, MakeYourPlanState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.thirdTextColor,
          appBar: CustomAppBar(
            showBackArrow: false,
            title: LocaleKeys.plan_your_trip.tr(),
            showLanguageButton: false,
            showTitle: true,
          ),
          body: Column(
            children: [
              Container(
                color: AppColors.white,
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () =>
                            context.read<MakeYourPlanCubit>().switchTab(1),
                        child: Container(
                          height: 60.h,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.bgColor,
                            border: Border(
                              bottom: BorderSide(
                                color: AppColors.lineColor,
                                width: 1,
                              ),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              LocaleKeys.plan_your_trip.tr(),
                              style: TextStyle(
                                color: state is MakeYourPlanTabSwitched &&
                                    state.tabIndex == 1
                                    ? AppColors.mainColor
                                    : AppColors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () =>
                            context.read<MakeYourPlanCubit>().switchTab(0),
                        child: Container(
                          height: 60.h,
                          decoration: BoxDecoration(
                            color: AppColors.bgColor,
                            border: Border(
                              bottom: BorderSide(
                                color: AppColors.lineColor,
                                width: 1,
                              ),
                              left: isArabic
                                  ? BorderSide.none
                                  : BorderSide(
                                color: AppColors.lineColor,
                                width: 2,
                              ),
                              right: isArabic
                                  ? BorderSide(
                                color: AppColors.lineColor,
                                width: 2,
                              )
                                  : BorderSide.none,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              LocaleKeys.offers.tr(),
                              style: TextStyle(
                                color: state is MakeYourPlanTabSwitched &&
                                    state.tabIndex == 0
                                    ? AppColors.mainColor
                                    : AppColors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: state is MakeYourPlanTabSwitched && state.tabIndex == 0
                    ? const OffersTab()
                    : const PlanTab(),
              ),
            ],
          ),
        );
      },
    );
  }
}
