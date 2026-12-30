import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:iyox_wormhole/utils/device_info.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

const _stagingSubdir = 'incoming';

Future<void> cleanupStagingDownloads() async {
  if (!Platform.isAndroid) return;
  try {
    final tempDir = await getTemporaryDirectory();
    final stagingRoot = Directory('${tempDir.path}/$_stagingSubdir');
    if (await stagingRoot.exists()) {
      await stagingRoot.delete(recursive: true);
    }
  } catch (err) {
    debugPrint('Cannot clean up staging downloads: $err');
  }
}

Future<String?> getDownloadPath() async {
  Directory? directory;
  try {
    if (Platform.isIOS) {
      directory = await getApplicationDocumentsDirectory();
    } else if (Platform.isAndroid) {
      final sdkInt = DeviceInfo().androidSdkInt;
      if (sdkInt != null && sdkInt <= 28) {
        final status = await Permission.storage.status;
        if (!status.isGranted) {
          final requested = await Permission.storage.request();
          if (!requested.isGranted) {
            return null;
          }
        }
      }

      final tempDir = await getTemporaryDirectory();
      directory = Directory(
        '${tempDir.path}/$_stagingSubdir/${DateTime.now().microsecondsSinceEpoch}',
      );
      await directory.create(recursive: true);
    } else {
      directory = await getDownloadsDirectory();
    }
  } catch (err) {
    debugPrint('Cannot get download folder path:$err');
  }
  return directory?.path;
}
