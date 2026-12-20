import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/shared/helper/global_helper.dart';
import 'package:flutter_sharez/features/send/view/widgets/server_info_tile.dart';
import 'package:flutter_sharez/shared/widget/os_logo.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ServerInfoBox extends ConsumerStatefulWidget {
  final ServerInfo serverInfo;
  const ServerInfoBox({super.key, required this.serverInfo});

  @override
  ConsumerState<ServerInfoBox> createState() => _ServerInfoBoxState();
}

class _ServerInfoBoxState extends ConsumerState<ServerInfoBox>
    with GlobalHelper {
  @override
  Widget build(BuildContext context) {
    final t = ref.watch(translationsPod);
    final theme = ShadTheme.of(context);

    return ShadCard(
      padding: const EdgeInsets.all(16),
      title: Row(
        children: [
          Icon(LucideIcons.info, size: 20, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              t.shareInfoMessage,
              style: theme.textTheme.large,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      description: Padding(
        padding: const EdgeInsets.only(top: 8.0),
        child: Text(
          t.wifiWarning,
          style: theme.textTheme.muted,
          overflow: TextOverflow.visible,
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 16),
          ServerInfoTile(
            icon: LucideIcons.smartphone,
            label: t.deviceNameLabel,
            value: widget.serverInfo.deviceName,
            copyText: widget.serverInfo.deviceName,
            copyMessage: t.deviceNameCopied,
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final useGrid = constraints.maxWidth > 500;
              if (useGrid) {
                return GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 4.5,
                  children: _buildResponsiveItems(context, t),
                );
              }
              return Column(
                children: _buildResponsiveItems(context, t),
              );
            },
          ),
        ],
      ),
    );
  }

  List<Widget> _buildResponsiveItems(BuildContext context, dynamic t) {
    return [
      ServerInfoTile(
        compact: true,
        icon: LucideIcons.link,
        label: t.ipLablel,
        value: widget.serverInfo.ip,
        copyText: widget.serverInfo.ip,
        copyMessage: t.copyIpMessage,
      ),
      ServerInfoTile(
        compact: true,
        icon: LucideIcons.plug,
        label: t.portLabel,
        value: widget.serverInfo.port.toString(),
        copyText: widget.serverInfo.port.toString(),
        copyMessage: t.portMessage,
      ),
      ServerInfoTile(
        compact: true,
        icon: LucideIcons.monitor,
        label: t.osLable,
        value: widget.serverInfo.os,
        customIcon: OSLogo(os: widget.serverInfo.os),
      ),
      ServerInfoTile(
        compact: true,
        icon: LucideIcons.cpu,
        label: t.osVersionLabel,
        value: widget.serverInfo.version,
      ),
    ];
  }
}
