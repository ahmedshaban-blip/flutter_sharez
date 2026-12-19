import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sharez/data/model/sender_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/shared/widget/os_logo.dart';
import 'package:flutter_sharez/translation_pod.dart';

@RoutePage(
  deferredLoading: true,
)
class DeviceInfoTabPage extends ConsumerWidget {
  final SenderModel senderModel;
  const DeviceInfoTabPage({super.key, required this.senderModel});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    return ListView(
      children: [
        ListTile(
          title: Text("${t.hostLabel}: ${senderModel.host}"),
        ),
        ListTile(
          title: Text("${t.ipLablel}: ${senderModel.ip}"),
        ),
        ListTile(
          title: Text("${t.portLabel}: ${senderModel.port}"),
        ),
        ListTile(
          title: Text("${t.osLable}: ${senderModel.os}"),
          trailing: OSLogo(os: senderModel.os),
        ),
        ListTile(
          title: Text("${t.osVersionLabel}: ${senderModel.version}"),
        )
      ],
    );
  }
}
