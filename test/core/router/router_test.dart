import 'package:flutter_sharez/core/router/router.dart';
import 'package:flutter_test/flutter_test.dart';

/// Characterisation of the route table, so the router survives the refactor.
void main() {
  late AppRouter router;

  setUp(() => router = AppRouter());

  test('the home route is the initial route at /', () {
    final home = router.routes.first;
    expect(home.path, '/');
    expect(home.initial, isTrue);
  });

  test('send and receive are the two top level tabs', () {
    final paths = router.routes.first.children!.map((r) => r.path).toList();
    expect(paths, containsAll(['send', 'receive']));
  });

  test('send redirects to its state page', () {
    final send = router.routes.first.children!.firstWhere((r) => r.path == 'send');
    final sendChildren = send.children!.map((r) => r.path).toList();
    expect(sendChildren, containsAll(['selectFiles', 'sendState']));
  });

  test('receive nests device share with info and sender files tabs', () {
    final receive =
        router.routes.first.children!.firstWhere((r) => r.path == 'receive');
    final deviceShare =
        receive.children!.firstWhere((r) => r.path == 'deviceShare');
    expect(
      deviceShare.children!.map((r) => r.path),
      containsAll(['info', 'senderFiles', 'myFiles']),
    );
  });

  test('the sidebar and app bar routes keep their paths', () {
    final topLevel = router.routes.skip(1).map((r) => r.path).toList();
    expect(
      topLevel,
      containsAll([
        '/download',
        '/settings',
        '/confirmation',
        '/qrScanner',
        '/manualConnect',
        '/helpDialog',
        '/changeLog',
        '/stopServerActionDialog',
      ]),
    );
  });

  test('every top level route declares a path', () {
    for (final route in router.routes) {
      expect(route.path, isNotNull);
      expect(route.path, isNotEmpty);
    }
  });
}
