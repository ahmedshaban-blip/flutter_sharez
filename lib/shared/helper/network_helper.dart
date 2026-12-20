import 'dart:io';

import 'package:flutter_sharez/bootstrap.dart';
import 'package:flutter_sharez/shared/exception/base_exception.dart';
import 'package:multiple_result/multiple_result.dart';

/// One IPv4 address of this device, with the interface that owns it.
class LocalAddress {
  const LocalAddress({required this.address, required this.interfaceName});

  final String address;
  final String interfaceName;

  /// A 169.254.x.x address only reaches the cable it is on, never another
  /// device on the Wi-Fi.
  bool get isLinkLocal => address.startsWith('169.254.');

  /// Hyper-V, WSL, Docker, VM and Bluetooth adapters hand out an address that
  /// looks local but that a phone on the Wi-Fi cannot open.
  bool get isVirtual => _virtualAdapter.hasMatch(interfaceName);

  /// Whether a device on the same network could actually open this address.
  bool get isReachableByPeers => !isLinkLocal && !isVirtual;

  @override
  String toString() => '$address on $interfaceName';
}

final RegExp _virtualAdapter = RegExp(
  r'vEthernet|Hyper-?V|WSL|VMware|VirtualBox|Docker|Loopback|Bluetooth|Npcap|Teredo|isatap|Tailscale|ZeroTier',
  caseSensitive: false,
);

final RegExp _private172 = RegExp(r'^172\.(1[6-9]|2\d|3[01])\.');

/// Every non-loopback IPv4 address of this device, with its interface name.
Future<Result<List<LocalAddress>, BaseException>> listLocalAddresses() async {
  try {
    final addresses = <LocalAddress>[];
    final interfaces = await NetworkInterface.list(
      type: InternetAddressType.IPv4,
    );
    for (final interface in interfaces) {
      for (final ip in interface.addresses) {
        if (ip.isLoopback) continue;
        talker.log('Found IP: ${ip.address} on ${interface.name}');
        addresses.add(
          LocalAddress(address: ip.address, interfaceName: interface.name),
        );
      }
    }
    return Success(addresses);
  } catch (e) {
    return Error(BaseException(message: e.toString()));
  }
}

/// The addresses another device on the same network could open, best first.
///
/// A machine has several: the Wi-Fi address a phone can reach, the WSL or
/// Hyper-V address it cannot, and the odd stale adapter. The Wi-Fi one has to
/// come first, because it is the address the QR code, the copy button and the
/// mDNS broadcast hand out.
List<LocalAddress> usableLocalAddresses(List<LocalAddress> all) {
  final usable = all.where((a) => a.isReachableByPeers).toList()
    ..sort((a, b) => _rank(a.address).compareTo(_rank(b.address)));
  return usable;
}

/// Home and office ranges first, then the ranges a virtual adapter tends to
/// use, then anything else.
int _rank(String address) {
  if (address.startsWith('192.168.')) return 0;
  if (address.startsWith('10.')) return 1;
  if (_private172.hasMatch(address)) return 2;
  return 3;
}

/// Returns the primary IPv4 address of this device that is not a loopback.
Future<Result<String, BaseException>> getDefaultAddress() async {
  final ipresult = await getAllIPs();
  return ipresult.when(
    (iplist) {
      if (iplist.isEmpty) {
        return Error(BaseException(message: "No IPs found"));
      } else {
        return Success(iplist.first);
      }
    },
    (error) {
      return Error(error);
    },
  );
}

/// Every available IPv4 address of this device, the ones a peer can reach
/// first.
Future<Result<List<String>, BaseException>> getAllIPs() async {
  final result = await listLocalAddresses();
  return result.when(
    (addresses) {
      final usable =
          usableLocalAddresses(addresses).map((a) => a.address).toList();
      final rest = addresses
          .where((a) => !usable.contains(a.address))
          .map((a) => a.address);
      return Success([...usable, ...rest]);
    },
    (error) => Error(error),
  );
}

/// Helper to get the network portion of an IP address (excluding the last octet).
List<String> getNetAddress(List<String> ipList) {
  List<String> netAdd = [];
  for (String ip in ipList) {
    var ipToList = ip.split('.');
    ipToList.removeLast();
    netAdd.add(ipToList.join('.'));
  }
  return netAdd;
}
