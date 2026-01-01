import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'device_info_lite_platform_interface.dart';

/// An implementation of [DeviceInfoLitePlatform] that uses method channels.
class MethodChannelDeviceInfoLite extends DeviceInfoLitePlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('device_info_lite');

  final eventChannel = const EventChannel('device_info_lite_event');

  static const _nativeTextView = "device_info_lite_native_text";

  @override
  Stream<int> downloadProgressStream() {
    return eventChannel
        .receiveBroadcastStream()
        .where((dynamic event) => event is int)
        .map((dynamic event) => event as int);
  }

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }

  @override
  Future<double?> getBatteryLevel() async {
    final batteryLevel = await methodChannel.invokeMethod<double>(
      'getBatteryLevel',
    );
    return batteryLevel;
  }
}

class NativeText extends StatelessWidget {
  final String text;
  final double fontSize;
  const NativeText({super.key, required this.text, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    print(text);
    if (Platform.isAndroid) {
      return NativeAndroidText(text: text, fontSize: fontSize);
    }
    throw "Unimplemented";
  }
}

class NativeAndroidText extends StatelessWidget {
  final String text;
  final double fontSize;
  const NativeAndroidText({
    super.key,
    required this.text,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return AndroidView(
      viewType: MethodChannelDeviceInfoLite._nativeTextView,
      layoutDirection: TextDirection.ltr,
      creationParams: {"text": text, "fontSize": fontSize.toDouble()},
      creationParamsCodec: const StandardMessageCodec(),
    );
  }
}
