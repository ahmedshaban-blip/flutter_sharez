import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/core/router/router.gr.dart';
import 'package:flutter_sharez/core/router/router_pod.dart';
import 'package:flutter_sharez/data/model/sender_model.dart';
import 'package:flutter_sharez/features/receive/controller/connect_cubit.dart';
import 'package:flutter_sharez/features/receive/controller/connect_cubit_pod.dart';
import 'package:flutter_sharez/features/receive/state/connect_btn_state_pod.dart';
import 'package:flutter_sharez/shared/helper/global_helper.dart';
import 'package:flutter_sharez/translation_pod.dart';
import 'package:flutter_sharez/shared/riverpod_ext/asynvalue_easy_when.dart';

class ConnectBtn extends ConsumerStatefulWidget {
  final SenderModel senderModel;
  const ConnectBtn({
    super.key,
    required this.senderModel,
  });

  @override
  ConsumerState<ConnectBtn> createState() => _ConnectBtnState();
}

class _ConnectBtnState extends ConsumerState<ConnectBtn> with GlobalHelper {
  @override
  Widget build(BuildContext context) {
    final t = ref.watch(translationsPod);
    final cubit = ref.watch(connectCubitProvider(widget.senderModel));
    return BlocConsumer<ConnectCubit, AsyncValue<ConnectBtnState>>(
      bloc: cubit,
      listenWhen: (previous, next) =>
          previous.value != next.value && next.value is ConenctionAcceptanceState,
      listener: (context, async) {
        final state = async.value;
        if (state is ConenctionAcceptanceState) {
          if (state.isAccepted) {
            showInfoSnack(
              child: const Text(
                'Connection accepted.',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            );
            ref
                .read(autorouterProvider)
                .navigate(DeviceShareRoute(senderModel: widget.senderModel));
          } else {
            showErrorSnack(
              child: const Text(
                "Connection rejected.",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            );
          }
        }
      },
      builder: (context, async) => async.easyWhen(
        data: (btnstate) => switch (btnstate) {
          UnconnectedState() => ElevatedButton.icon(
              onPressed: cubit.connectToDevice,
              icon: const Icon(Icons.subdirectory_arrow_right),
              label: Text(t.connect),
            ),
          ConnectingState() => const ElevatedButton(
              onPressed: null,
              child: CircularProgressIndicator.adaptive(),
            ),
          ConenctionAcceptanceState(:final isAccepted) => ElevatedButton.icon(
              onPressed: () {
                if (isAccepted) {
                  ref.read(autorouterProvider).navigate(
                      DeviceShareRoute(senderModel: widget.senderModel));
                } else {
                  cubit.connectToDevice();
                }
              },
              icon: isAccepted
                  ? const Icon(Icons.done)
                  : const Icon(Icons.subdirectory_arrow_right),
              label: Text(isAccepted ? t.goToSender : t.retry),
            ),
          ConnectionFailedState() => ElevatedButton.icon(
              onPressed: cubit.connectToDevice,
              icon: const Icon(Icons.subdirectory_arrow_right),
              label: Text(t.retry),
            ),
        },
      ),
    );
  }
}
