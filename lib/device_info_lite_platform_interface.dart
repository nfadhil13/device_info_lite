import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'device_info_lite_method_channel.dart';

abstract class DeviceInfoLitePlatform extends PlatformInterface {
  /// Constructs a DeviceInfoLitePlatform.
  DeviceInfoLitePlatform() : super(token: _token);

  static final Object _token = Object();

  static DeviceInfoLitePlatform _instance = MethodChannelDeviceInfoLite();

  /// The default instance of [DeviceInfoLitePlatform] to use.
  ///
  /// Defaults to [MethodChannelDeviceInfoLite].
  static DeviceInfoLitePlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [DeviceInfoLitePlatform] when
  /// they register themselves.
  static set instance(DeviceInfoLitePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Stream<int> downloadProgressStream() {
    throw UnimplementedError(
      'downloadProgressStream() has not been implemented.',
    );
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  Future<double?> getBatteryLevel() {
    throw UnimplementedError('getBatteryLevel() has not been implemented.');
  }
}
