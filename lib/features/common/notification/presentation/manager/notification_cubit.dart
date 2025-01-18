import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(NotificationInitial());

  void loadNotifications() {
    emit(NotificationLoaded(notifications: [
      {
        "message": "لقد قام المرشد بإلغاء رحلتك القادمة إلى (الدرعية - شارع التحلية - البوليفارد)، يمكنك القيام بـ:",
        "actions": ["إعادة الرحلة", "حذف الرحلة"]
      },
      {
        "message": "تم دفع مبلغ 500 ريال خاصة برحلتك إلى (الدرعية - شارع التحلية - البوليفارد).",
      },
      {
        "message": "تذكر أن متبقي 1 يوم على رحلتك إلى (الدرعية - شارع التحلية - البوليفارد).",
      },
      {
        "message": "لقد قام المرشد محمد علي السيد بتقييمك على رحلتك إلى (الدرعية - شارع التحلية - البوليفارد).",
        "rating": 4,
      }
    ]));
  }
}
