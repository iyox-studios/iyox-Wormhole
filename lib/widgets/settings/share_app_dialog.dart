import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iyox_wormhole/i18n/strings.g.dart';
import 'package:iyox_wormhole/utils/logger.dart';
import 'package:share_plus/share_plus.dart';

class AppStoreLink {
  final String name;
  final String url;
  final IconData icon;

  const AppStoreLink({
    required this.name,
    required this.url,
    required this.icon,
  });

  String get host => Uri.parse(url).host;
}

class ShareAppDialog extends StatefulWidget {
  const ShareAppDialog({super.key});

  static const List<AppStoreLink> links = [
    AppStoreLink(
      name: 'Google Play',
      url: 'https://play.google.com/store/apps/details?id=com.iyox.wormhole',
      icon: Icons.shop_outlined,
    ),
    AppStoreLink(
      name: 'F-Droid',
      url: 'https://f-droid.org/packages/com.iyox.wormhole',
      icon: Icons.android_outlined,
    ),
    AppStoreLink(
      name: 'IzzyOnDroid',
      url: 'https://apt.izzysoft.de/packages/com.iyox.wormhole',
      icon: Icons.storefront_outlined,
    ),
    AppStoreLink(
      name: 'GitHub',
      url: 'https://github.com/iyox-studios/iyox-Wormhole',
      icon: Icons.code_rounded,
    ),
  ];

  @override
  State<ShareAppDialog> createState() => _ShareAppDialogState();
}

class _ShareAppDialogState extends State<ShareAppDialog> {
  String? _copiedUrl;
  Timer? _copiedResetTimer;

  @override
  void dispose() {
    _copiedResetTimer?.cancel();
    super.dispose();
  }

  Rect? _shareOriginFromContext(BuildContext context) {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  Future<void> _copyText(String text, {String? markUrl}) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;

    if (markUrl != null) {
      _copiedResetTimer?.cancel();
      setState(() => _copiedUrl = markUrl);
      _copiedResetTimer = Timer(const Duration(seconds: 2), () {
        if (mounted && _copiedUrl == markUrl) {
          setState(() => _copiedUrl = null);
        }
      });
    }
  }

  Future<void> _shareText(
    BuildContext originContext,
    String text, {
    String? subject,
    String? markUrl,
  }) async {
    try {
      final result = await SharePlus.instance.share(
        ShareParams(
          text: text,
          subject: subject,
          sharePositionOrigin: _shareOriginFromContext(originContext),
        ),
      );
      if (result.status == ShareResultStatus.unavailable) {
        await _copyText(text, markUrl: markUrl);
      }
    } catch (e) {
      getLogger().w('Failed to share text: $e');
      await _copyText(text, markUrl: markUrl);
    }
  }

  Future<void> _shareAllLinks(BuildContext originContext) async {
    final allLinksText = [
      'iyox Wormhole',
      for (final link in ShareAppDialog.links) '${link.name}: ${link.url}',
    ].join('\n');
    await _shareText(originContext, allLinksText, subject: 'iyox Wormhole');
  }

  BorderRadius _itemBorderRadius(int index, int count) {
    const outer = Radius.circular(20);
    const inner = Radius.circular(6);
    if (count <= 1) return const BorderRadius.all(outer);
    if (index == 0) {
      return const BorderRadius.only(
        topLeft: outer,
        topRight: outer,
        bottomLeft: inner,
        bottomRight: inner,
      );
    }
    if (index == count - 1) {
      return const BorderRadius.only(
        topLeft: inner,
        topRight: inner,
        bottomLeft: outer,
        bottomRight: outer,
      );
    }
    return const BorderRadius.all(inner);
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final links = ShareAppDialog.links;

    return AlertDialog(
      title: Text(t.pages.settings.share_app_label),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < links.length; i++) ...[
                  if (i > 0) const SizedBox(height: 3),
                  _StoreLinkTile(
                    link: links[i],
                    borderRadius: _itemBorderRadius(i, links.length),
                    isCopied: _copiedUrl == links[i].url,
                    onShare: (originContext) => _shareText(
                      originContext,
                      links[i].url,
                      subject: 'iyox Wormhole (${links[i].name})',
                      markUrl: links[i].url,
                    ),
                    onCopy: () => _copyText(
                      links[i].url,
                      markUrl: links[i].url,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actionsOverflowAlignment: OverflowBarAlignment.end,
      actionsOverflowButtonSpacing: 8,
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.common.generic_acknowledge),
        ),
        Builder(
          builder: (buttonContext) => FilledButton.tonalIcon(
            onPressed: () => _shareAllLinks(buttonContext),
            icon: const Icon(Icons.share_outlined, size: 18),
            label: Text(t.pages.settings.share_all_links),
          ),
        ),
      ],
    );
  }
}

class _StoreLinkTile extends StatelessWidget {
  const _StoreLinkTile({
    required this.link,
    required this.borderRadius,
    required this.isCopied,
    required this.onShare,
    required this.onCopy,
  });

  final AppStoreLink link;
  final BorderRadius borderRadius;
  final bool isCopied;
  final void Function(BuildContext originContext) onShare;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final materialLocalizations = MaterialLocalizations.of(context);

    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: borderRadius,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => onShare(context),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  link.icon,
                  size: 20,
                  color: colorScheme.onSecondaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      link.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleSmall?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      link.host,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              IconButton(
                tooltip: materialLocalizations.copyButtonLabel,
                iconSize: 20,
                visualDensity: VisualDensity.compact,
                color: isCopied
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
                onPressed: onCopy,
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(scale: animation, child: child),
                  ),
                  child: Icon(
                    isCopied ? Icons.check_rounded : Icons.copy_outlined,
                    key: ValueKey(isCopied),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
