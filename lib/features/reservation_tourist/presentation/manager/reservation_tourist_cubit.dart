import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'reservation_tourist_state.dart';

class ReservationTouristCubit extends Cubit<ReservationTouristState> {
  ReservationTouristCubit() : super(ReservationTouristInitial());

  List<Map<String, dynamic>> reservationsTomorrow = [];
  List<Map<String, dynamic>> upcomingReservations = [];

  void loadReservations() {
       reservationsTomorrow = [
        {
          "cities": ["الدرعية", "شارع التحلية", "البوليفارد"],
          "selectedCity": "الدرعية",
          "tripDate": "12/01/2025",
          "deleteConfirmationMessage": "هل تريد حذف هذه الرحلة؟",
          "imageUrl": "https://randomuser.me/api/portraits/men/1.jpg",
          "guideName": "محمد السيد",
          "guideContact": "0551234567",
          "tripStartTime": "09:00 AM",
          "tripEndTime": "05:00 PM",
          "totalCost": "300 SAR",
          "additionalNotes": "يرجى الوصول قبل الموعد بـ 15 دقيقة.",
          "tripStatus": "Confirmed",
          "children": 2,
          "adults": 3,
          "recommendations": [
            "ارتداء ملابس مريحة.",
            "إحضار زجاجة ماء.",
            "الالتزام بالمواعيد المحددة."
          ],
        },
        {
          "cities": ["حي السفارات", "واجهة الرياض", "جامعة الملك سعود"],
          "selectedCity": "حي السفارات",
          "tripDate": "12/01/2025",
          "deleteConfirmationMessage": "هل تريد حذف هذه الرحلة؟",
          "imageUrl": "https://randomuser.me/api/portraits/women/1.jpg",
          "guideName": "فاطمة الزهراء",
          "guideContact": "0567891234",
          "tripStartTime": "10:00 AM",
          "tripEndTime": "06:00 PM",
          "totalCost": "400 SAR",
          "additionalNotes": "يرجى إحضار بطاقة الهوية.",
          "tripStatus": "Pending",
          "children": 1,
          "adults": 2,
          "recommendations": [
            "إحضار بطاقة الهوية.",
            "الالتزام بجدول الجولة.",
          ],
        },
      ];

      upcomingReservations = [
        {
          "cities": ["الرياض", "شارع العليا", "النخيل مول"],
          "selectedCity": "الرياض",
          "tripDate": "15/01/2025",
          "deleteConfirmationMessage": "هل تريد حذف هذه الرحلة؟",
          "imageUrl": "https://randomuser.me/api/portraits/men/2.jpg",
          "guideName": "خالد الشمري",
          "guideContact": "0539876543",
          "tripStartTime": "08:00 AM",
          "tripEndTime": "04:00 PM",
          "totalCost": "250 SAR",
          "additionalNotes": "يُفضل ارتداء ملابس مريحة.",
          "tripStatus": "Confirmed",
          "children": 0,
          "adults": 4,
          "recommendations": [
            "ارتداء ملابس مريحة.",
            "الوصول إلى نقطة الالتقاء قبل الموعد.",
          ],
        },
        {
          "cities": ["مركز الملك عبد الله المالي", "حديقة الملك سلمان"],
          "selectedCity": "مركز الملك عبد الله المالي",
          "tripDate": "17/01/2025",
          "deleteConfirmationMessage": "هل تريد حذف هذه الرحلة؟",
          "imageUrl": "https://randomuser.me/api/portraits/women/2.jpg",
          "guideName": "نورة العتيبي",
          "guideContact": "0523456789",
          "tripStartTime": "02:00 PM",
          "tripEndTime": "10:00 PM",
          "totalCost": "350 SAR",
          "additionalNotes": "يرجى حمل زجاجة ماء وواقي شمس.",
          "tripStatus": "Confirmed",
          "children": 2,
          "adults": 2,
          "recommendations": [
            "إحضار واقي شمس وزجاجة ماء.",
            "اتباع تعليمات المرشد.",
          ],
        },
      ];


    emit(ReservationTouristLoaded(
      reservationsTomorrow: reservationsTomorrow,
      upcomingReservations: upcomingReservations,
    ));
  }

  void clearReservations() {
    reservationsTomorrow = [];
    upcomingReservations = [];
    emit(ReservationTouristLoaded(
      reservationsTomorrow: reservationsTomorrow,
      upcomingReservations: upcomingReservations,
    ));
  }
}
