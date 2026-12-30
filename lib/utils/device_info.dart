import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

class DeviceInfo {
  DeviceInfo._internal();

  factory DeviceInfo() => _instance;
  static final _instance = DeviceInfo._internal();

  BaseDeviceInfo? _deviceInfo;

  BaseDeviceInfo? get deviceInfo => _deviceInfo;

  Future<void> init() async {
    final plugin = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      _deviceInfo = await plugin.androidInfo;
    } else if (Platform.isLinux) {
      _deviceInfo = await plugin.linuxInfo;
    }
  }

  int? get androidSdkInt {
    final info = _deviceInfo;
    return switch (info) {
      AndroidDeviceInfo() => info.version.sdkInt,
      _ => null,
    };
  }

  bool get supportsDynamicColor {
    final sdkInt = androidSdkInt;
    return sdkInt != null && sdkInt >= 31;
  }
}
