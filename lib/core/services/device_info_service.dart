import 'package:firebase_messaging/firebase_messaging.dart';

class DeviceService {
  Future<String?> getDeviceId() async {
    try {
       final fcmToken = await FirebaseMessaging.instance.getToken();
      return fcmToken;
    } catch (e) {
      print("Error getting FCM token: $e");
      return null;
    }
  }
}
