import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/data/model/receiver_model.dart';
import 'package:flutter_sharez/features/confirm_connection/view/widgets/connection_detail_line.dart';
import 'package:flutter_sharez/shared/widget/os_logo.dart';
import 'package:flutter_sharez/translation_pod.dart';

@RoutePage(
  deferredLoading: true,
)
class ConfirmConnectionDialogPage extends ConsumerWidget {
  const ConfirmConnectionDialogPage({
    super.key,
    required this.receiverModel,
    required this.onCofirmation,
    this.isConfirmingReceiver = true,
  });

  final ReceiverModel receiverModel;
  final bool isConfirmingReceiver;

  final void Function(bool) onCofirmation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    final label = isConfirmingReceiver ? t.confirmReceiver : t.confirmSender;

    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: AlertDialog(
        title: Center(
          child: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ConnectionDetailLine(
                label: '$label ${t.labelName}: ',
                value: receiverModel.host,
              ),
              OSLogo(os: receiverModel.os),
              ConnectionDetailLine(
                label: '$label ${t.labelIp}: ',
                value: receiverModel.ip,
              ),
              ConnectionDetailLine(
                label: '$label ${t.labelPort}: ',
                value: receiverModel.port.toString(),
              ),
              ConnectionDetailLine(
                label: '$label ${t.labelOs}: ',
                value: receiverModel.os,
              ),
              ConnectionDetailLine(
                label: '$label ${t.labelVersion}: \n',
                value: receiverModel.version,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  t.connectionRequest,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onCofirmation(true);
            },
            child: Text(
              t.acceptConnection,
              style: TextStyle(color: Theme.of(context).colorScheme.primary),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onCofirmation(false);
            },
            child: Text(
              t.rejectConnection,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          )
        ],
      ),
    );
  }
}
