import 'dart:io';

import 'package:flutter/services.dart';
import 'package:iyox_wormhole/utils/logger.dart';

class PlatformChannel {
  static const MethodChannel _channel =
      MethodChannel('com.iyox.wormhole/platform');

  static Future<String> saveToDownloads({
    required String sourcePath,
    required String fileName,
  }) async {
    if (!Platform.isAndroid) return fileName;
    final savedName = await _channel.invokeMethod<String>(
      'saveToDownloads',
      {
        'sourcePath': sourcePath,
        'fileName': fileName,
      },
    );
    return savedName ?? fileName;
  }

  static Future<void> setKeepScreenOn(bool enabled) async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod<void>(
        'setKeepScreenOn',
        <String, dynamic>{'enabled': enabled},
      );
    } catch (e) {
      getLogger().w('Failed to set keep screen on ($enabled): $e');
    }
  }
}
