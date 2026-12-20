import 'package:flutter/foundation.dart';
import 'package:flutter_sharez/shared/helper/network_helper.dart';

/// What this device can honestly say about being reachable on the local
/// network.
///
/// It says nothing about the internet: the files this app shares never leave
/// the network the two devices are on, so an internet probe has nothing to say
/// about whether sharing works.
@immutable
class LanStatus {
  const LanStatus({
    this.addresses = const <LocalAddress>[],
    this.checked = false,
  });

  /// Every non-loopback address this device has, virtual adapters included.
  final List<LocalAddress> addresses;

  /// False until the first read has come back, so a screen never accuses the
  /// network before it has looked.
  final bool checked;

  /// The addresses a device on the same network could open, best first.
  List<LocalAddress> get usable => usableLocalAddresses(addresses);

  /// Whether another device on this network can reach this one.
  bool get isReachable => usable.isNotEmpty;

  /// The address the QR code and the copy button should hand out.
  String? get address => isReachable ? usable.first.address : null;

  @override
  bool operator ==(Object other) =>
      other is LanStatus &&
      other.checked == checked &&
      listEquals(other.addresses, addresses);

  @override
  int get hashCode => Object.hash(checked, Object.hashAll(addresses));
}
