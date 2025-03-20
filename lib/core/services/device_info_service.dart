import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';

class DeviceService {
    Future<String?> getDeviceId() async {
    final deviceInfo = DeviceInfoPlugin();

    String? deviceId;

    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      deviceId = androidInfo.id;
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      deviceId = iosInfo.identifierForVendor;
    } else {
      deviceId = 'Unknown';
    }

    return deviceId;
  }
}
