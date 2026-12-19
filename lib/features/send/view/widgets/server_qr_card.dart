import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/features/send/view/widgets/share_on_web.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The portal address as a QR code, with the share-on-web sheet behind it.
class ServerQrCard extends ConsumerWidget {
  const ServerQrCard({super.key, required this.serverInfo});

  final ServerInfo serverInfo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final t = ref.watch(translationsPod);

    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            t.shareInfoMessage,
            style: theme.textTheme.small.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
            overflow: TextOverflow.visible,
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.black12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: QrImageView(
              data: 'fshare:${serverInfo.ip}:${serverInfo.port}',
              version: QrVersions.auto,
              size: 140,
              gapless: true,
              embeddedImage: const AssetImage(
                  'assets/images/logo/ic_launcher_adaptive_fore.png'),
              embeddedImageStyle: const QrEmbeddedImageStyle(size: Size(30, 30)),
              dataModuleStyle: const QrDataModuleStyle(color: Colors.black),
              eyeStyle: const QrEyeStyle(color: Colors.black),
            ),
          ),
          const SizedBox(height: 12),
          ShadButton.outline(
            width: double.infinity,
            size: ShadButtonSize.sm,
            onPressed: () async {
              showShadSheet(
                context: context,
                side: ShadSheetSide.bottom,
                barrierColor: Colors.black.withValues(alpha: 0.4),
                builder: (context) => ShareOnWebSheet(serverInfo: serverInfo),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(LucideIcons.globe, size: 14),
                const SizedBox(width: 6),
                Text(t.shareOnWeb, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
