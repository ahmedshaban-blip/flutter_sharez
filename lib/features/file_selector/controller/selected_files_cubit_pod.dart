import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/file_selector/controller/selected_files_cubit.dart';

/// One SelectedFilesCubit for the app: BlocProvider at the root for widgets,
/// and reachable from Riverpod notifiers and the sender service.
final selectedFilesCubitProvider = Provider<SelectedFilesCubit>((ref) {
  final cubit = SelectedFilesCubit();
  ref.onDispose(cubit.close);
  return cubit;
});
