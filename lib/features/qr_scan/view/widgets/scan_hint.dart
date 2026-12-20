import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/translation_pod.dart';

/// The pill at the bottom that says what to do, or that the code was read.
class ScanHint extends ConsumerWidget {
  const ScanHint({super.key, required this.found});

  final bool found;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsPod);
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.black54,
          borderRadius: BorderRadius.circular(32),
        ),
        child: Text(
          found ? t.scanCodeSaved : t.scanAlignHint,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
