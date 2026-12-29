import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iyox_wormhole/i18n/strings.g.dart';
import 'package:iyox_wormhole/rust/api.dart';
import 'package:iyox_wormhole/rust/wormhole/types/events.dart';
import 'package:iyox_wormhole/rust/wormhole/types/t_update.dart';
import 'package:iyox_wormhole/rust/wormhole/types/value.dart';
import 'package:iyox_wormhole/utils/error_dialog.dart';
import 'package:iyox_wormhole/utils/logger.dart';
import 'package:iyox_wormhole/utils/paths.dart';
import 'package:iyox_wormhole/utils/platform_channel.dart';
import 'package:iyox_wormhole/utils/shared_prefs.dart';
import 'package:iyox_wormhole/utils/transfer_progress.dart';
import 'package:iyox_wormhole/utils/type_helpers.dart';

class ReceivingPage extends StatefulWidget {
  const ReceivingPage({super.key, required this.code});

  final String code;

  @override
  State<ReceivingPage> createState() => _ReceivingPageState();
}

class _ReceivingPageState extends State<ReceivingPage> {
  int totalReceiveBytes = 0;
  String humanReadableTotalSize = '';
  String sizeProgressText = '';
  String speedEtaText = '';
  int receivedBytes = 0;
  bool transferring = false;
  bool downloadStarted = false;
  final _prefs = SharedPrefs();
  final _progressTracker = TransferProgressTracker();
  StreamSubscription<TUpdate>? _transferSubscription;
  CancelToken? _cancelToken;
  String fileName = '';
  String connectionTypeInfo = '';
  String statusMessage = '';
  bool isFinished = false;
  String? finalFilePath;
  String? _stagingFolder;

  @override
  void initState() {
    super.initState();
    if (_prefs.keepScreenOn) {
      unawaited(PlatformChannel.setKeepScreenOn(true));
    }
    startReceiving();
  }

  Future<void> _cleanupStagingFolder() async {
    final folder = _stagingFolder;
    _stagingFolder = null;
    if (folder == null) return;
    try {
      final dir = Directory(folder);
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _cancelToken?.cancel();
    _cancelToken?.dispose();
    unawaited(PlatformChannel.setKeepScreenOn(false));
    unawaited(_transferSubscription?.cancel());
    unawaited(_cleanupStagingFolder());
    super.dispose();
  }

  Future<bool?> _showBackDialog() {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        final t = Translations.of(context);
        return AlertDialog(
          title: Text(t.pages.send.abort_transfer_title),
          content: Text(t.pages.send.abort_transfer_message),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(textStyle: Theme.of(context).textTheme.labelLarge),
              child: Text(t.pages.send.abort_transfer_no),
              onPressed: () {
                Navigator.pop(context, false);
              },
            ),
            TextButton(
              style: TextButton.styleFrom(textStyle: Theme.of(context).textTheme.labelLarge),
              child: Text(t.pages.send.abort_transfer_yes),
              onPressed: () {
                Navigator.pop(context, true);
              },
            ),
          ],
        );
      },
    );
  }

  void startReceiving() async {
    final downloadPath = await getDownloadPath();
    if (Platform.isAndroid) {
      _stagingFolder = downloadPath;
    }

    if (downloadPath == null) {
      if (mounted) {
        final t = Translations.of(context);
        Navigator.of(context).pop();
        await showErrorDialog(
          context: context,
          errorMessage: t.common.generic_error,
        );
      }
      return;
    }

    if (!mounted) {
      await _cleanupStagingFolder();
      return;
    }
    final t = Translations.of(context);
    setState(() {
      statusMessage = t.pages.receive.status_connecting;
    });

    final serverConfig = ServerConfig(
      rendezvousUrl: _prefs.rendezvousUrl,
      transitUrl: _prefs.transitUrl,
    );

    final cancelToken = CancelToken();
    _cancelToken = cancelToken;

    final stream = requestFile(
      code: widget.code,
      storageFolder: downloadPath,
      serverConfig: serverConfig,
      cancel: cancelToken,
    );

    setState(() {
      transferring = true;
      downloadStarted = false;
    });

    _transferSubscription = stream.listen((e) async {
      if (!mounted) return;
      final t = Translations.of(context);
      debugPrint(e.event.toString());
      switch (e.event) {
        case Events.startTransfer:
          _progressTracker.start();
          setState(() {
            downloadStarted = true;
            speedEtaText = '';
            statusMessage = t.pages.receive.status_transferring;
          });
          break;
        case Events.finished:
          final finishedValue = e.getValue() as String;
          var savedName = finishedValue.split('/').last;

          if (Platform.isAndroid) {
            try {
              savedName = await PlatformChannel.saveToDownloads(
                sourcePath: finishedValue,
                fileName: savedName.isNotEmpty ? savedName : 'download',
              );
            } on PlatformException catch (err) {
              unawaited(PlatformChannel.setKeepScreenOn(false));
              getLogger().e('Failed to save download: ${err.message}');
              if (mounted) {
                Navigator.of(context).pop();
                await showErrorDialog(
                  context: context,
                  errorMessage: err.message ?? t.common.generic_error,
                );
              }
              return;
            } catch (err) {
              unawaited(PlatformChannel.setKeepScreenOn(false));
              getLogger().e('Failed to save download: $err');
              if (mounted) {
                Navigator.of(context).pop();
                await showErrorDialog(
                  context: context,
                  errorMessage: err.toString(),
                );
              }
              return;
            } finally {
              await _cleanupStagingFolder();
            }
          }

          unawaited(PlatformChannel.setKeepScreenOn(false));
          if (!mounted) return;
          setState(() {
            transferring = false;
            isFinished = true;
            fileName = savedName;
            sizeProgressText = humanReadableTotalSize;
            speedEtaText = '';
            statusMessage = t.pages.receive.status_finished(
              name: savedName.isNotEmpty ? savedName : 'Unknown',
            );
          });
          break;

        case Events.sent:
          setState(() {
            receivedBytes = e.getValue() as int;
            if (totalReceiveBytes > 0) {
              final stats =
                  _progressTracker.update(receivedBytes, totalReceiveBytes);
              sizeProgressText = stats.formatSizeProgress();
              speedEtaText = stats.formatSpeedAndEta(t);
            }
          });
          break;
        case Events.total:
          setState(() {
            final totalValue = e.getValue();
            totalReceiveBytes = totalValue is int ? totalValue : 0;
            humanReadableTotalSize = formatBytes(totalReceiveBytes, 2);
            sizeProgressText = humanReadableTotalSize;
          });
          break;

        case Events.error:
          await _cleanupStagingFolder();
          final String errorMessage;
          if (e.value is Value_Error) {
            final err = e.value as Value_Error;
            getLogger().e('Native Error: ${err.field0}');
            errorMessage = err.field0.toString();
          } else if (e.value is Value_ErrorValue) {
            final err = e.value as Value_ErrorValue;
            getLogger().e('Native Error: ${err.field0}, ${err.field1}');
            errorMessage = err.field1.isNotEmpty
                ? '${err.field0}: ${err.field1}'
                : err.field0.toString();
          } else {
            errorMessage = t.common.generic_error;
          }

          if (mounted) {
            Navigator.of(context).pop();
            await showErrorDialog(context: context, errorMessage: errorMessage);
          }
          break;
        case Events.connectionType:
          if (e.value is Value_ConnectionType) {
            final connectionType = e.value as Value_ConnectionType;
            setState(() {
              connectionTypeInfo = formatConnectionInfo(
                connectionType.field0,
                connectionType.field1,
                t,
              );
            });
          }
          break;
        default:
          getLogger().w('Unknown event: ${e.event.toString()}');
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final displayedSize =
        sizeProgressText.isNotEmpty ? sizeProgressText : humanReadableTotalSize;
    return Scaffold(
      body: PopScope(
        canPop: isFinished || !transferring,
        onPopInvokedWithResult: (bool didPop, Object? result) async {
          if (didPop) {
            return;
          }
          final bool shouldPop = await _showBackDialog() ?? false;
          if (context.mounted && shouldPop) {
            _cancelToken?.cancel();
            Navigator.pop(context);
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                if (fileName.isNotEmpty)
                  Text(fileName, style: Theme.of(context).textTheme.titleMedium, textAlign: TextAlign.center),
                if (displayedSize.isNotEmpty)
                  Text(displayedSize, style: Theme.of(context).textTheme.bodySmall, textAlign: TextAlign.center),
                const SizedBox(height: 15),
                if (!isFinished)
                  LinearProgressIndicator(
                    value: downloadStarted && totalReceiveBytes > 0 ? receivedBytes / totalReceiveBytes : null,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(18),
                  ),
                const SizedBox(height: 15),
                Text(statusMessage, style: Theme.of(context).textTheme.bodyMedium, textAlign: TextAlign.center),
                if (speedEtaText.isNotEmpty && !isFinished) ...[
                  const SizedBox(height: 5),
                  Text(speedEtaText, style: Theme.of(context).textTheme.bodySmall, textAlign: TextAlign.center),
                ],
                if (connectionTypeInfo.isNotEmpty && !isFinished) ...[
                  const SizedBox(height: 5),
                  Text(connectionTypeInfo, style: Theme.of(context).textTheme.bodySmall, textAlign: TextAlign.center),
                ],
                if (isFinished) ...[
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      // Optionally, open the downloaded file/folder
                      // if (finalFilePath != null) { ... }
                    },
                    child: Text(t.common.generic_acknowledge),
                  )
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
