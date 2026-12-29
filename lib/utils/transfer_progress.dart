import 'dart:math';

import 'package:iyox_wormhole/i18n/strings.g.dart';
import 'package:iyox_wormhole/rust/wormhole/types/value.dart';

String formatBytes(int bytes, [int decimals = 2]) {
  if (bytes <= 0) return '0 B';
  const suffixes = ['B', 'KB', 'MB', 'GB', 'TB', 'PB', 'EB', 'ZB', 'YB'];
  final i = (log(bytes) / log(1024)).floor().clamp(0, suffixes.length - 1);
  return '${(bytes / pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}';
}

String formatSpeed(double bytesPerSecond) {
  if (bytesPerSecond <= 0) return '0 B/s';
  return '${formatBytes(bytesPerSecond.round(), 1)}/s';
}

String formatDuration(Duration duration) {
  final totalSeconds = duration.inSeconds;
  if (totalSeconds < 1) return '<1s';
  if (totalSeconds < 60) return '${totalSeconds}s';

  final hours = totalSeconds ~/ 3600;
  final minutes = (totalSeconds % 3600) ~/ 60;
  final seconds = totalSeconds % 60;

  if (hours > 0) {
    return '${hours}h ${minutes}m';
  }
  return '${minutes}m ${seconds}s';
}

String formatConnectionInfo(
  ConnectionType type,
  String endpoint,
  Translations t,
) {
  final kind = switch (type) {
    ConnectionType.direct => t.common.connection_direct,
    ConnectionType.relay => t.common.connection_relay,
  };
  final label = endpoint.isNotEmpty ? '$kind ($endpoint)' : kind;
  return t.pages.send.connection_info(type: label);
}

class TransferStats {
  final int transferredBytes;
  final int totalBytes;
  final double? bytesPerSecond;
  final Duration? eta;

  const TransferStats({
    required this.transferredBytes,
    required this.totalBytes,
    this.bytesPerSecond,
    this.eta,
  });

  String formatSizeProgress() {
    if (totalBytes <= 0) return '';
    return '${formatBytes(transferredBytes, 2)} / ${formatBytes(totalBytes, 2)}';
  }

  String formatSpeedAndEta(Translations t) {
    final speed = bytesPerSecond;
    if (speed == null || speed <= 0) return '';
    final speedStr = formatSpeed(speed);
    final remaining = eta;
    if (remaining == null) return speedStr;
    return t.common.transfer_eta(speed: speedStr, eta: formatDuration(remaining));
  }
}

class TransferProgressTracker {
  DateTime? _startTime;
  DateTime? _lastSampleTime;
  int _lastSampleBytes = 0;
  double? _smoothedBytesPerSecond;

  static const double _emaAlpha = 0.25;
  static const int _minSampleIntervalMs = 200;

  void start({DateTime? now}) {
    final timestamp = now ?? DateTime.now();
    _startTime = timestamp;
    _lastSampleTime = timestamp;
    _lastSampleBytes = 0;
    _smoothedBytesPerSecond = null;
  }

  void reset() {
    _startTime = null;
    _lastSampleTime = null;
    _lastSampleBytes = 0;
    _smoothedBytesPerSecond = null;
  }

  TransferStats update(
    int transferredBytes,
    int totalBytes, {
    DateTime? now,
  }) {
    final timestamp = now ?? DateTime.now();
    _startTime ??= timestamp;
    _lastSampleTime ??= timestamp;

    final sampleElapsedMs =
        timestamp.difference(_lastSampleTime!).inMilliseconds;

    if (sampleElapsedMs >= _minSampleIntervalMs) {
      final deltaBytes = transferredBytes - _lastSampleBytes;
      if (deltaBytes >= 0) {
        final instantRate = deltaBytes / (sampleElapsedMs / 1000.0);
        if (_smoothedBytesPerSecond == null) {
          _smoothedBytesPerSecond = instantRate;
        } else {
          _smoothedBytesPerSecond =
              (_emaAlpha * instantRate) +
              ((1.0 - _emaAlpha) * _smoothedBytesPerSecond!);
        }
      }
      _lastSampleTime = timestamp;
      _lastSampleBytes = transferredBytes;
    } else if (_smoothedBytesPerSecond == null) {
      final totalElapsedMs = timestamp.difference(_startTime!).inMilliseconds;
      if (totalElapsedMs >= _minSampleIntervalMs && transferredBytes > 0) {
        _smoothedBytesPerSecond = transferredBytes / (totalElapsedMs / 1000.0);
      }
    }

    Duration? eta;
    final rate = _smoothedBytesPerSecond;
    if (rate != null && rate > 0 && totalBytes > transferredBytes) {
      final remainingSeconds = ((totalBytes - transferredBytes) / rate).ceil();
      eta = Duration(seconds: remainingSeconds);
    }

    return TransferStats(
      transferredBytes: transferredBytes,
      totalBytes: totalBytes,
      bytesPerSecond: rate,
      eta: eta,
    );
  }
}
