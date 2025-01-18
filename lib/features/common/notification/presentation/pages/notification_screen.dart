import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:satourz/core/utils/app_colors.dart';
import 'package:satourz/features/common/notification/presentation/manager/notification_cubit.dart';
import 'package:satourz/features/common/notification/presentation/widgets/basic_notification_widget.dart';
import 'package:satourz/features/common/notification/presentation/widgets/rating_notification_widget.dart';
import 'package:satourz/shared_widgets/custom_appbar.dart';

import '../../../../../injection_container.dart';
import '../widgets/action_notification_widget.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NotificationCubit>()..loadNotifications(),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: CustomAppBar(
          showBackArrow: true,
          title: 'الإشعارات',
          showLanguageButton: false,
          showTitle: true,
        ),
        body: BlocBuilder<NotificationCubit, NotificationState>(
          builder: (context, state) {
            if (state is NotificationLoaded) {
              return ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                itemCount: state.notifications.length + 1,
                separatorBuilder: (context, index) => Divider(
                  color: AppColors.lineColor,
                  thickness: 1,
                  height: 0,
                ),
                itemBuilder: (context, index) {
                  if (index == state.notifications.length) {
                    // Add a divider after the last notification
                    return Divider(
                      color: AppColors.lineColor,
                      thickness: 1,
                      height: 0,
                    );
                  }

                  final notification = state.notifications[index];
                  if (notification.containsKey("rating")) {
                    return RatingNotificationWidget(notification: notification);
                  } else if (notification.containsKey("actions")) {
                    return ActionNotificationWidget(notification: notification);
                  } else {
                    return BasicNotificationWidget(notification: notification);
                  }
                },
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
