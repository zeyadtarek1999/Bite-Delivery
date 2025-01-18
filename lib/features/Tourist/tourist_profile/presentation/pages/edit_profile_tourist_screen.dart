import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/gen/assets.gen.dart';
import 'package:satourz/features/Tourist/tourist_profile/presentation/manager/profile_tourist_cubit.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileTouristCubit()..loadProfile(),
      child: Scaffold(
        backgroundColor: AppColors.thirdTextColor,
        appBar: const CustomAppBar(
          showBackArrow: true,
          title: 'تعديل المعلومات',
          showLanguageButton: false,
          showTitle: true,
        ),
        body: BlocBuilder<ProfileTouristCubit, ProfileTouristState>(
          builder: (context, state) {
            if (state is ProfileTouristLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ProfileTouristLoaded) {
              final cubit = context.read<ProfileTouristCubit>();
              return Padding(
                padding: EdgeInsets.only(top: 8.0.h),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16.r),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTextField(
                          context,
                          label: 'الاسم',
                          initialValue: state.name,
                          icon: Assets.icons.profile,
                        ),
                        SizedBox(height: 16.h),
                        _buildTextField(
                          context,
                          label: 'البريد الإلكتروني',
                          initialValue: state.email,
                          icon: Assets.icons.email,
                        ),
                        SizedBox(height: 16.h),
                        _buildTextField(
                          context,
                          label: 'الهاتف',
                          initialValue: state.phoneNumber,
                          icon: Assets.icons.phone,
                        ),
                        SizedBox(height: 16.h),
                        _buildPasswordField(
                          context,
                          label: 'كلمة السر',
                          icon: Assets.icons.lock,
                          cubit: cubit,
                          isPasswordVisible: state.isPasswordVisible,
                        ),
                        const Spacer(),
                        _buildConfirmButton(context),
                      ],
                    ),
                  ),
                ),
              );
            }
            return const Center(child: Text('Failed to load profile.'));
          },
        ),
      ),
    );
  }

  Widget _buildTextField(BuildContext context,
      {required String label, required String initialValue, required SvgGenImage icon}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: 14.sp,
            color: AppColors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: AppColors.hintColor.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              icon.svg(
                colorFilter: ColorFilter.mode(AppColors.hintColor, BlendMode.srcIn),
                width: 24.w,
                height: 24.h,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: TextFormField(
                  initialValue: initialValue,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField(BuildContext context,
      {required String label, required SvgGenImage icon, required ProfileTouristCubit cubit, required bool isPasswordVisible}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: 14.sp,
            color: AppColors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: AppColors.hintColor.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              icon.svg(
                colorFilter: ColorFilter.mode(AppColors.hintColor, BlendMode.srcIn),
                width: 24.w,
                height: 24.h,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: TextFormField(
                  obscureText: !isPasswordVisible,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                        color: AppColors.hintColor,
                      ),
                      onPressed: cubit.togglePasswordVisibility,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Handle confirmation action
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.mainColor,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Text(
          "تأكيد التغييرات",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
