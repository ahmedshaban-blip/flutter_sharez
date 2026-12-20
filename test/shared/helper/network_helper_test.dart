import 'package:flutter_sharez/shared/helper/network_helper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NetworkHelper Tests', () {
    test('getNetAddress should extract proper network address', () {
      final ipList = ['192.168.1.1', '10.0.0.15', '172.16.12.1'];
      final expectedNetAdd = ['192.168.1', '10.0.0', '172.16.12'];
      
      final result = getNetAddress(ipList);
      
      expect(result, expectedNetAdd);
    });

    test('getNetAddress should handle empty list', () {
      final result = getNetAddress([]);
      expect(result, []);
    });

    test('getNetAddress should handle single octet IPs (e.g., "127")', () {
      final result = getNetAddress(['127']);
      expect(result, ['']); // Splits by "." and removes last, leaves empty list then joins to ""
    });

    test('getNetAddress should handle malformed IPs or irregular segments', () {
      // "192.168.1" (only 3 segments) -> ["192", "168"] -> "192.168"
      final result = getNetAddress(['192.168.1']);
      expect(result, ['192.168']);
    });

    test('getNetAddress should handle trailing dots', () {
       // "192.168.1.1." -> ["192", "168", "1", "1", ""] 
       // remove last -> ["192", "168", "1", "1"] 
       // join -> "192.168.1.1"
      final result = getNetAddress(['192.168.1.1.']);
      expect(result, ['192.168.1.1']);
    });

    test('getNetAddress should handle segment-less non-dots', () {
      final result = getNetAddress(['localhost']);
      expect(result, ['']);
    });
  });

  group('LocalAddress', () {
    test('a Wi-Fi address is one a peer can reach', () {
      const wifi = LocalAddress(address: '192.168.1.24', interfaceName: 'Wi-Fi');
      expect(wifi.isReachableByPeers, isTrue);
    });

    test('the WSL and Hyper-V adapter is not', () {
      const wsl = LocalAddress(
        address: '172.18.64.1',
        interfaceName: 'vEthernet (WSL (Hyper-V firewall))',
      );
      expect(wsl.isVirtual, isTrue);
      expect(wsl.isReachableByPeers, isFalse);
    });

    test('a link-local address is not', () {
      const linkLocal = LocalAddress(
        address: '169.254.10.7',
        interfaceName: 'Ethernet',
      );
      expect(linkLocal.isReachableByPeers, isFalse);
    });

    test('the virtual adapters a Windows machine grows are all excluded', () {
      const virtual = [
        LocalAddress(address: '172.20.0.1', interfaceName: 'vEthernet (Default Switch)'),
        LocalAddress(address: '172.17.0.1', interfaceName: 'Docker Desktop'),
        LocalAddress(address: '192.168.56.1', interfaceName: 'VirtualBox Host-Only Network'),
        LocalAddress(address: '192.168.164.1', interfaceName: 'VMware Network Adapter VMnet8'),
      ];
      expect(usableLocalAddresses(virtual), isEmpty);
    });
  });

  group('usableLocalAddresses', () {
    test('puts the home network first and the virtual adapter last', () {
      const all = [
        LocalAddress(address: '172.18.64.1', interfaceName: 'vEthernet (WSL)'),
        LocalAddress(address: '10.0.0.7', interfaceName: 'Ethernet'),
        LocalAddress(address: '192.168.1.24', interfaceName: 'Wi-Fi'),
      ];
      final usable = usableLocalAddresses(all);
      expect(usable.map((a) => a.address), ['192.168.1.24', '10.0.0.7']);
    });

    test('is empty when there is no network at all', () {
      expect(usableLocalAddresses(const []), isEmpty);
    });
  });
}
