import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/i18n/strings.g.dart';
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

final t = AppLocale.en.buildSync();

void main() {
  group('htmlFiles', () {
    test('wears the Quvlox identity, not the old indigo portal', () {
      final html = htmlFiles(files: const [], serverInfo: info(), t: t);
      expect(html, contains('Quvlox Share'));
      expect(html, contains('#16a37f'));
      expect(html, contains('#081217'));
      expect(html, isNot(contains('#6366f1')));
      expect(html, isNot(contains('Sharez')));
    });

    test('names the device that is sharing', () {
      final html = htmlFiles(files: const [], serverInfo: info(), t: t);
      expect(html, contains('Ahmed-Laptop is sharing'));
    });

    test('ships the empty state and the size formatter', () {
      // The list itself is fetched and rendered in the page, so the template
      // carries the empty state and the helper that formats sizes.
      final html = htmlFiles(files: const [], serverInfo: info(), t: t);
      expect(html, contains('Nothing shared yet'));
      expect(html, contains('formatBytes'));
    });
  });

  group('the page as one document', () {
    final html = htmlFiles(files: const [], serverInfo: info(), t: t);

    test('opens once and closes once', () {
      expect(html.trimLeft(), startsWith('<!DOCTYPE html>'));
      expect(html.trimRight(), endsWith('</html>'));
      expect(html.split('<html').length, 2);
      expect(html.split('<script>').length, 2);
    });

    test('keeps the device address the browser should dial', () {
      expect(html, contains('192.168.1.10:4242'));
      expect(html, isNot(contains('uuid-a')));
    });

    test('carries the grid, the modal and no unrendered style variable', () {
      expect(html, contains('id="file-container"'));
      expect(html, contains('id="preview-modal"'));
      expect(html.contains(r'$portal'), isFalse);
    });

    test('keeps the script escapes a string interpolation could eat', () {
      expect(html, contains("fetch('/filepath')"));
      expect(html, contains(r'new WebSocket(`${protocol}'));
      expect(html, contains('connectWS();'));
    });
  });
}
