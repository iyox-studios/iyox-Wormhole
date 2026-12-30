import 'package:flutter/material.dart';
import 'package:iyox_wormhole/i18n/strings.g.dart';
import 'package:iyox_wormhole/rust/wormhole/types/value.dart';
import 'package:iyox_wormhole/utils/transfer_progress.dart';

class TransferProgressView extends StatelessWidget {
  const TransferProgressView({
    super.key,
    required this.icon,
    required this.title,
    this.fileName = '',
    this.progress,
    this.sizeText = '',
    this.speedEtaText = '',
    this.connectionType,
    this.connectionEndpoint = '',
    this.isFinished = false,
    this.onCancel,
    this.onAcknowledge,
  });

  final IconData icon;
  final String title;
  final String fileName;
  final double? progress;
  final String sizeText;
  final String speedEtaText;
  final ConnectionType? connectionType;
  final String connectionEndpoint;
  final bool isFinished;
  final VoidCallback? onCancel;
  final VoidCallback? onAcknowledge;

  static const _tabularFeatures = [FontFeature.tabularFigures()];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final t = Translations.of(context);

    final clampedProgress = progress?.clamp(0.0, 1.0);
    final percentText =
        clampedProgress != null ? '${(clampedProgress * 100).round()}%' : '';

    return SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _StatusBadge(
                  icon: isFinished ? Icons.check_rounded : icon,
                  isFinished: isFinished,
                ),
                const SizedBox(height: 20),
                Text(
                  title,
                  style: textTheme.headlineSmall?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                if (!isFinished && fileName.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    fileName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
                const SizedBox(height: 28),
                Card.filled(
                  color: colorScheme.surfaceContainerLow,
                  margin: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: isFinished
                        ? _FinishedSummary(
                            fileName: fileName,
                            sizeText: sizeText,
                          )
                        : _ProgressCardContent(
                            progress: clampedProgress,
                            percentText: percentText,
                            sizeText: sizeText,
                            speedEtaText: speedEtaText,
                          ),
                  ),
                ),
                if (!isFinished) ...[
                  const SizedBox(height: 16),
                  ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 36),
                    child: Center(
                      child: AnimatedOpacity(
                        opacity: connectionType != null ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: connectionType != null
                            ? _ConnectionPill(
                                type: connectionType!,
                                endpoint: connectionEndpoint,
                              )
                            : const SizedBox.shrink(),
                      ),
                    ),
                  ),
                ],
                if (isFinished && onAcknowledge != null) ...[
                  const SizedBox(height: 28),
                  FilledButton(
                    onPressed: onAcknowledge,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(160, 52),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(t.common.generic_acknowledge),
                  ),
                ] else if (!isFinished && onCancel != null) ...[
                  const SizedBox(height: 20),
                  OutlinedButton(
                    onPressed: onCancel,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(140, 48),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(t.common.cancel),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({
    required this.icon,
    required this.isFinished,
  });

  final IconData icon;
  final bool isFinished;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        shape: BoxShape.circle,
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        switchInCurve: Curves.easeOutBack,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: ScaleTransition(scale: animation, child: child),
        ),
        child: Icon(
          icon,
          key: ValueKey(isFinished ? 'finished' : icon.codePoint),
          size: isFinished ? 32 : 28,
          color: colorScheme.onPrimaryContainer,
        ),
      ),
    );
  }
}

class _ProgressCardContent extends StatelessWidget {
  const _ProgressCardContent({
    required this.progress,
    required this.percentText,
    required this.sizeText,
    required this.speedEtaText,
  });

  final double? progress;
  final String percentText;
  final String sizeText;
  final String speedEtaText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 28),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (percentText.isNotEmpty) ...[
                Text(
                  percentText,
                  style: textTheme.titleLarge?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                    fontFeatures: TransferProgressView._tabularFeatures,
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  sizeText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontFeatures: TransferProgressView._tabularFeatures,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        LinearProgressIndicator(
          value: progress,
          minHeight: 8,
          borderRadius: BorderRadius.circular(8),
          backgroundColor: colorScheme.surfaceContainerHighest,
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 20),
          child: AnimatedOpacity(
            opacity: speedEtaText.isNotEmpty ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 180),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                speedEtaText,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontFeatures: TransferProgressView._tabularFeatures,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FinishedSummary extends StatelessWidget {
  const _FinishedSummary({
    required this.fileName,
    required this.sizeText,
  });

  final String fileName;
  final String sizeText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: colorScheme.secondaryContainer,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            Icons.insert_drive_file_outlined,
            size: 22,
            color: colorScheme.onSecondaryContainer,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (fileName.isNotEmpty)
                Text(
                  fileName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              if (sizeText.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  sizeText,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontFeatures: TransferProgressView._tabularFeatures,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ConnectionPill extends StatefulWidget {
  const _ConnectionPill({
    required this.type,
    required this.endpoint,
  });

  final ConnectionType type;
  final String endpoint;

  @override
  State<_ConnectionPill> createState() => _ConnectionPillState();
}

class _ConnectionPillState extends State<_ConnectionPill> {
  bool _showEndpoint = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final t = Translations.of(context);
    final isDirect = widget.type == ConnectionType.direct;
    final hasEndpoint = widget.endpoint.isNotEmpty;
    final label = formatConnectionLabel(
      widget.type,
      _showEndpoint ? widget.endpoint : '',
      t,
    );

    return Material(
      color: colorScheme.surfaceContainerHigh,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: hasEndpoint
            ? () => setState(() => _showEndpoint = !_showEndpoint)
            : null,
        child: AnimatedSize(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isDirect ? Icons.bolt_rounded : Icons.cloud_outlined,
                  size: 16,
                  color: isDirect
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
