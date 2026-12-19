import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/send/controller/transfer_log_pod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ProviderContainer container;
  late TransferLogNotifier notifier;

  setUp(() {
    container = ProviderContainer();
    notifier = container.read(transferLogPod.notifier);
    addTearDown(container.dispose);
  });

  test('a session starts empty and not started', () {
    final session = container.read(transferLogPod);
    expect(session.startedAt, isNull);
    expect(session.entries, isEmpty);
    expect(session.requests, 0);
    expect(session.bytesServed, 0);
  });

  test('start records the time and clears anything before it', () {
    notifier.record(method: 'GET', file: 'a.pdf', status: 200, bytes: 10);
    final at = DateTime(2026, 12, 19, 12, 48);
    notifier.start(at);
    final session = container.read(transferLogPod);
    expect(session.startedAt, at);
    expect(session.entries, isEmpty);
  });

  test('record prepends the newest line and sums bytes and requests', () {
    notifier.record(method: 'HEAD', file: 'a.pdf', status: 200, bytes: 0);
    notifier.record(method: 'GET', file: 'a.pdf', status: 206, bytes: 512);
    final session = container.read(transferLogPod);
    expect(session.entries.first.method, 'GET');
    expect(session.entries.first.status, 206);
    expect(session.requests, 2);
    expect(session.bytesServed, 512);
  });

  test('the log is capped at fifty entries', () {
    for (var i = 0; i < 60; i++) {
      notifier.record(method: 'GET', file: 'f$i.bin', status: 200, bytes: 1);
    }
    final session = container.read(transferLogPod);
    expect(session.entries, hasLength(TransferLogNotifier.maxEntries));
    expect(session.entries.first.file, 'f59.bin');
  });

  test('reset empties the session', () {
    notifier.start(DateTime(2026, 12, 19, 12, 48));
    notifier.record(method: 'GET', file: 'a.pdf', status: 200, bytes: 4);
    notifier.reset();
    expect(container.read(transferLogPod).entries, isEmpty);
    expect(container.read(transferLogPod).startedAt, isNull);
  });

  test('an entry formats its clock as 24 hour mono text', () {
    final entry = TransferLogEntry(
      at: DateTime(2026, 12, 19, 9, 5, 7),
      method: 'GET',
      file: 'a.pdf',
      status: 200,
      bytes: 1,
    );
    expect(entry.clock, '09:05:07');
  });
}
