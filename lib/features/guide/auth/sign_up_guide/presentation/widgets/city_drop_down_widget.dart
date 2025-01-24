import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/generated/locale_keys.g.dart';
import '../../../../../../core/utils/app_colors.dart';
import 'package:satourz/features/guide/auth/sign_up_guide/presentation/manager/sign_up_guide_cubit.dart';

class CityDropdown extends StatelessWidget {
  final String hintText;

  const CityDropdown({super.key, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        final cubit = context.read<SignUpGuideCubit>();

        return GestureDetector(
          onTap: () => _showCityPicker(context),
          child: Container(
            width: double.infinity,
            height: 50.h,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColors.brown,
              border: Border.all(
                color: AppColors.darkGrey,
                width: 0.5.w,
              ),
              borderRadius: BorderRadius.circular(18.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BlocBuilder<SignUpGuideCubit, SignUpGuideState>(
                  builder: (context, state) {
                    final selectedCity = cubit.selectedCity;
                    return Text(
                      selectedCity ?? hintText,
                      style: TextStyle(
                        color: selectedCity != null
                            ? AppColors.white
                            : AppColors.lineColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    );
                  },
                ),
                Icon(Icons.arrow_drop_down, color: AppColors.lineColor),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCityPicker(BuildContext context) {
    final cubit = context.read<SignUpGuideCubit>();

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Container(
            padding: EdgeInsets.all(16.w),
            height: 400.h,
            width: 300.w,
            decoration: BoxDecoration(
              color: AppColors.brown,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              children: [
                Text(
                  LocaleKeys.selectCity.tr(),
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 16.h),
                TextField(
                  onChanged: cubit.filterCities,
                  decoration: InputDecoration(
                    hintText: LocaleKeys.selectCity.tr(),
                    hintStyle: const TextStyle(color: Colors.white70),
                    prefixIcon: const Icon(Icons.search, color: Colors.white),
                    filled: true,
                    fillColor: AppColors.brown.withOpacity(0.2),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: const BorderSide(color: Colors.white),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: const BorderSide(color: Colors.white),
                    ),
                  ),
                  style: const TextStyle(color: Colors.white),
                ),
                SizedBox(height: 16.h),
                Expanded(
                  child: BlocBuilder<SignUpGuideCubit, SignUpGuideState>(
                    builder: (context, state) {
                      final cities = cubit.filteredCities;

                      if (cities.isEmpty) {
                        return Center(
                          child: Text(
                            LocaleKeys.noCitiesFound.tr(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        );
                      }

                      return ListView.separated(
                        itemCount: cities.length,
                        separatorBuilder: (_, __) => Divider(
                          color: AppColors.lineColor,
                          height: 1,
                        ),
                        itemBuilder: (context, index) {
                          final city = cities[index];
                          return ListTile(
                            title: Text(
                              city,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            onTap: () {
                              cubit.selectCity(city);
                              Navigator.pop(context);
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
