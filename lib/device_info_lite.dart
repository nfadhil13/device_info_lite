import 'device_info_lite_platform_interface.dart';

class DeviceInfoLite {
  Future<String?> getPlatformVersion() {
    return DeviceInfoLitePlatform.instance.getPlatformVersion();
  }

  Future<double?> getBatteryLevel() {
    return DeviceInfoLitePlatform.instance.getBatteryLevel();
  }

  Stream<int> downloadProgressStream() {
    return DeviceInfoLitePlatform.instance.downloadProgressStream();
  }
}
