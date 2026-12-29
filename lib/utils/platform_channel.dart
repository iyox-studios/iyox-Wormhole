import 'dart:io';

import 'package:flutter/services.dart';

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
}
