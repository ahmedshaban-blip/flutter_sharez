import 'package:file_picker/file_picker.dart';
import 'package:flutter_sharez/data/model/server_info.dart';
import 'package:flutter_sharez/shared/helper/file_list_html_render.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final info = ServerInfo(
    ip: '192.168.1.7',
    allIps: const ['192.168.1.7'],
    port: 8080,
    host: 'ahmed-laptop',
    deviceName: 'windows-1234',
    deviceUUID: 'uuid-1',
    os: 'windows',
    version: '10.0',
  );

  final html = htmlFiles(files: const <PlatformFile>[], serverInfo: info);

  test('the page is one complete document', () {
    expect(html.trimLeft(), startsWith('<!DOCTYPE html>'));
    expect(html.trimRight(), endsWith('</html>'));
    expect(html.split('<html').length, 2);
    expect(html.split('<script>').length, 2);
  });

  test('it carries this device and no other', () {
    expect(html, contains('windows-1234 is sharing'));
    expect(html, contains('192.168.1.7:8080'));
    expect(html, contains('ahmed-laptop'));
    expect(html, isNot(contains('uuid-1')));
  });

  test('the grid and the modal are both there', () {
    expect(html, contains('id="file-container"'));
    expect(html, contains('id="preview-modal"'));
    expect(html.contains('portalBaseStyles'), isFalse);
  });

  test('the script keeps its own escaping intact', () {
    // The page is built by string interpolation, so a template literal that
    // loses its escape would ship a broken script to the browser.
    expect(html, contains('fetch(\'/filepath\')'));
    expect(html, contains('new WebSocket(`\${protocol}'));
    expect(html, contains('connectWS();'));
  });
}
