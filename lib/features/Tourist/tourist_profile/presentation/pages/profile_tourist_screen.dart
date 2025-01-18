import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/Tourist/tourist_profile/presentation/manager/profile_tourist_cubit.dart';
import 'package:satourz/features/Tourist/tourist_profile/presentation/widgets/log_out_section.dart';
import 'package:satourz/features/Tourist/tourist_profile/presentation/widgets/navigation_options_section.dart';
import 'package:satourz/features/Tourist/tourist_profile/presentation/widgets/notification_and_language_section.dart';
import 'package:satourz/features/Tourist/tourist_profile/presentation/widgets/previous_trip_section.dart';
import 'package:satourz/features/Tourist/tourist_profile/presentation/widgets/profile_info_section.dart';
import 'package:satourz/injection_container.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';

class TouristProfileScreen extends StatelessWidget {
  const TouristProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProfileTouristCubit>()..loadProfile(),
      child: Scaffold(
        backgroundColor: AppColors.thirdTextColor,
        appBar: const CustomAppBar(
          showBackArrow: true,
          title: 'الشخصية',
          showLanguageButton: false,
          showTitle: true,
        ),
        body: BlocBuilder<ProfileTouristCubit, ProfileTouristState>(
          builder: (context, state) {
            if (state is ProfileTouristLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ProfileTouristLoaded) {
              final cubit = context.read<ProfileTouristCubit>();
              return SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 10.h),
                    ProfileInfoSection(state: state),
                    Divider(color: Colors.transparent, height: 10.h),
                    NotificationAndLanguageSection(state: state, cubit: cubit),
                    Divider(color: Colors.transparent, height: 10.h),
                    PreviousTripsWidget(
                      onTap: () {
                        // Navigate to previous trips
                      },
                    ),
                    Divider(color: Colors.transparent, height: 10.h),
                    const NavigationOptionsSection(),
                    Divider(color: Colors.transparent, height: 10.h),
                    const LogoutButton(),
                  ],
                ),
              );
            }
            return const Center(child: Text('Failed to load profile.'));
          },
        ),
      ),
    );
  }
}
