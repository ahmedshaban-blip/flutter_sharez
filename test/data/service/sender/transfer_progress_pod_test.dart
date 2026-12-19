import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/data/service/sender/transfer_progress_pod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Characterisation of the upload progress map as it behaves today.
void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer();
    addTearDown(container.dispose);
  });

  test('starts empty', () {
    expect(container.read(uploadProgressPod), isEmpty);
  });

  test('the first update creates an entry with no speed yet', () {
    container.read(uploadProgressPod.notifier).updateProgress('a.zip', 1000, 100);
    final info = container.read(uploadProgressPod)['a.zip']!;
    expect(info.fileName, 'a.zip');
    expect(info.totalSize, 1000);
    expect(info.sentBytes, 100);
    expect(info.speed, 0);
    expect(info.progress, closeTo(0.1, 0.0001));
  });

  test('later updates accumulate sent bytes', () {
    final notifier = container.read(uploadProgressPod.notifier);
    notifier.updateProgress('a.zip', 1000, 100);
    notifier.updateProgress('a.zip', 1000, 250);
    expect(container.read(uploadProgressPod)['a.zip']!.sentBytes, 350);
  });

  test('two files are tracked independently', () {
    final notifier = container.read(uploadProgressPod.notifier);
    notifier.updateProgress('a.zip', 1000, 100);
    notifier.updateProgress('b.zip', 500, 500);
    final state = container.read(uploadProgressPod);
    expect(state.keys, containsAll(['a.zip', 'b.zip']));
    expect(state['b.zip']!.progress, 1.0);
  });

  test('progress is zero when the total size is unknown', () {
    final info = TransferInfo(
      fileName: 'x',
      totalSize: 0,
      sentBytes: 10,
      speed: 0,
      lastUpdate: DateTime.fromMillisecondsSinceEpoch(0),
    );
    expect(info.progress, 0);
  });

  test('removeTransfer drops only that file', () {
    final notifier = container.read(uploadProgressPod.notifier);
    notifier.updateProgress('a.zip', 1000, 100);
    notifier.updateProgress('b.zip', 1000, 100);
    notifier.removeTransfer('a.zip');
    expect(container.read(uploadProgressPod).keys, ['b.zip']);
  });

  test('removing an unknown file changes nothing', () {
    final notifier = container.read(uploadProgressPod.notifier);
    notifier.updateProgress('a.zip', 1000, 100);
    notifier.removeTransfer('missing.zip');
    expect(container.read(uploadProgressPod).keys, ['a.zip']);
  });
}
