import 'package:flutter/material.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/features/send/view/widgets/privacy_note_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/recently_shared_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/send_actions.dart';
import 'package:flutter_sharez/features/send/view/widgets/server_info_box.dart';
import 'package:flutter_sharez/features/send/view/widgets/session_summary_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/shortcuts_hint_card.dart';
import 'package:flutter_sharez/features/send/view/widgets/transfer_log_card.dart';

/// The stack of cards beside or below the QR: the portal address, the actions,
/// this session, the log, what was shared before, the privacy note and the
/// keyboard hints.
class SendSecondaryActions extends StatelessWidget {
  const SendSecondaryActions({super.key, required this.serverInfo});

  final ServerInfo serverInfo;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ServerInfoBox(serverInfo: serverInfo),
        const SizedBox(height: 12),
        SendActions(serverInfo: serverInfo),
        const SizedBox(height: 12),
        const SessionSummaryCard(),
        const SizedBox(height: 12),
        const TransferLogCard(),
        const SizedBox(height: 12),
        const RecentlySharedCard(),
        const SizedBox(height: 12),
        const PrivacyNoteCard(),
        const SizedBox(height: 12),
        const ShortcutsHintCard(),
      ],
    );
  }
}
