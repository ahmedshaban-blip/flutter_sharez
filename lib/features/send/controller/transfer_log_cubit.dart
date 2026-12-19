import 'package:flutter_bloc/flutter_bloc.dart';

/// One line in the transfer log: what was asked for, what came back and how
/// many bytes went out.
class TransferLogEntry {
  const TransferLogEntry({
    required this.at,
    required this.method,
    required this.file,
    required this.status,
    required this.bytes,
  });

  final DateTime at;
  final String method;
  final String file;
  final int status;
  final int bytes;

  String get clock {
    final h = at.hour.toString().padLeft(2, '0');
    final m = at.minute.toString().padLeft(2, '0');
    final s = at.second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }
}

/// The current sharing session: when the portal came up and what it served.
class TransferSession {
  const TransferSession({this.startedAt, this.entries = const []});

  final DateTime? startedAt;
  final List<TransferLogEntry> entries;

  int get requests => entries.length;

  int get bytesServed =>
      entries.fold<int>(0, (sum, entry) => sum + entry.bytes);

  TransferSession copyWith({
    DateTime? startedAt,
    List<TransferLogEntry>? entries,
  }) =>
      TransferSession(
        startedAt: startedAt ?? this.startedAt,
        entries: entries ?? this.entries,
      );
}

/// In memory only: a log of the running session, not history.
class TransferLogCubit extends Cubit<TransferSession> {
  TransferLogCubit() : super(const TransferSession());

  static const int maxEntries = 50;

  void start(DateTime at) {
    emit(TransferSession(startedAt: at));
  }

  void record({
    required String method,
    required String file,
    required int status,
    required int bytes,
    DateTime? at,
  }) {
    final entry = TransferLogEntry(
      at: at ?? DateTime.now(),
      method: method,
      file: file,
      status: status,
      bytes: bytes,
    );
    emit(state.copyWith(entries: [entry, ...state.entries].take(maxEntries).toList()));
  }

  void reset() {
    emit(const TransferSession());
  }
}
