import Flutter
import UIKit

public class DeviceInfoLitePlugin: NSObject, FlutterPlugin {
  private var eventSink: FlutterEventSink?

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "device_info_lite", binaryMessenger: registrar.messenger())
    let eventChannel = FlutterEventChannel(name: "device_info_lite_event", binaryMessenger:
                                            registrar.messenger())
    eventChannel.setStreamHandler(DummyHandler())

    let instance = DeviceInfoLitePlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
    UIDevice.current.isBatteryMonitoringEnabled = true
      
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPlatformVersion":
      result("iOS " + UIDevice.current.systemVersion)
    case "getBatteryLevel":
        let device = UIDevice.current
            device.isBatteryMonitoringEnabled = true
            if device.batteryState == .unknown {
              result(FlutterError(code: "UNAVAILABLE",
                                  message: "Battery info unavailable",
                                  details: nil))
            } else {
              result(Int(device.batteryLevel * 100))
        }
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}


class DummyHandler: NSObject, FlutterStreamHandler {
    public func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink)  -> FlutterError? {
        Task {
            for i in 1...5 { // Closed range: includes both 1 and 5
                events(i)
                try? await Task.sleep(nanoseconds: 1_000_000_000)  // Sleep for 2 seconds
            }

        }
        return nil
    }

    public func onCancel(withArguments arguments: Any?) -> FlutterError? {
        return nil
    }
}
