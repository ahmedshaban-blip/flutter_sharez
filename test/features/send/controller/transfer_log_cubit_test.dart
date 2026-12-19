import 'package:flutter_sharez/features/send/controller/transfer_log_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TransferLogCubit', () {
    late TransferLogCubit cubit;

    setUp(() => cubit = TransferLogCubit());
    tearDown(() => cubit.close());

    test('starts with no session', () {
      expect(cubit.state.startedAt, isNull);
      expect(cubit.state.entries, isEmpty);
    });

    test('start records when the portal came up', () {
      final at = DateTime(2026, 12, 19, 10, 30);
      cubit.start(at);
      expect(cubit.state.startedAt, at);
    });

    test('record keeps the newest entry first', () {
      cubit.record(method: 'GET', file: 'a.pdf', status: 200, bytes: 10);
      cubit.record(method: 'GET', file: 'b.pdf', status: 200, bytes: 20);
      expect(cubit.state.entries.map((e) => e.file), ['b.pdf', 'a.pdf']);
    });

    test('bytesServed sums every entry and requests counts them', () {
      cubit.record(method: 'GET', file: 'a.pdf', status: 200, bytes: 10);
      cubit.record(method: 'GET', file: 'b.pdf', status: 200, bytes: 32);
      expect(cubit.state.bytesServed, 42);
      expect(cubit.state.requests, 2);
    });

    test('keeps at most maxEntries', () {
      for (var i = 0; i < TransferLogCubit.maxEntries + 5; i++) {
        cubit.record(method: 'GET', file: '$i.pdf', status: 200, bytes: 1);
      }
      expect(cubit.state.entries, hasLength(TransferLogCubit.maxEntries));
      expect(cubit.state.entries.first.file, '${TransferLogCubit.maxEntries + 4}.pdf');
    });

    test('reset clears the session', () {
      cubit.start(DateTime(2026, 12, 19));
      cubit.record(method: 'GET', file: 'a.pdf', status: 200, bytes: 1);
      cubit.reset();
      expect(cubit.state.startedAt, isNull);
      expect(cubit.state.entries, isEmpty);
    });

    test('entry clock is zero padded', () {
      final entry = TransferLogEntry(
        at: DateTime(2026, 12, 19, 9, 5, 3),
        method: 'GET',
        file: 'a.pdf',
        status: 200,
        bytes: 1,
      );
      expect(entry.clock, '09:05:03');
    });
  });
}
