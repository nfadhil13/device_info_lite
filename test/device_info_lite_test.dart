import 'package:flutter_test/flutter_test.dart';
import 'package:device_info_lite/device_info_lite.dart';
import 'package:device_info_lite/device_info_lite_platform_interface.dart';
import 'package:device_info_lite/device_info_lite_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockDeviceInfoLitePlatform
    with MockPlatformInterfaceMixin
    implements DeviceInfoLitePlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<double?> getBatteryLevel() {
    // TODO: implement getBatteryLevel
    throw UnimplementedError();
  }
}

void main() {
  final DeviceInfoLitePlatform initialPlatform =
      DeviceInfoLitePlatform.instance;

  test('$MethodChannelDeviceInfoLite is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelDeviceInfoLite>());
  });

  test('getPlatformVersion', () async {
    DeviceInfoLite deviceInfoLitePlugin = DeviceInfoLite();
    MockDeviceInfoLitePlatform fakePlatform = MockDeviceInfoLitePlatform();
    DeviceInfoLitePlatform.instance = fakePlatform;

    expect(await deviceInfoLitePlugin.getPlatformVersion(), '42');
  });
}
