import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/shared/helper/file_list_html_render.dart';
import 'package:flutter_test/flutter_test.dart';

ServerInfo info() => ServerInfo(
      ip: '192.168.1.10',
      port: 4242,
      host: 'Ahmed-Laptop',
      deviceName: 'Ahmed-Laptop',
      deviceUUID: 'uuid-a',
      os: 'windows',
      version: '2.0.0',
    );

void main() {
  group('htmlFiles', () {
    test('wears the Quvlox identity, not the old indigo portal', () {
      final html = htmlFiles(files: const [], serverInfo: info());
      expect(html, contains('Quvlox Share'));
      expect(html, contains('#16a37f'));
      expect(html, contains('#081217'));
      expect(html, isNot(contains('#6366f1')));
      expect(html, isNot(contains('Sharez')));
    });

    test('names the device that is sharing', () {
      final html = htmlFiles(files: const [], serverInfo: info());
      expect(html, contains('Ahmed-Laptop is sharing'));
    });

    test('ships the empty state and the size formatter', () {
      // The list itself is fetched and rendered in the page, so the template
      // carries the empty state and the helper that formats sizes.
      final html = htmlFiles(files: const [], serverInfo: info());
      expect(html, contains('Nothing shared yet'));
      expect(html, contains('formatBytes'));
    });
  });
}
