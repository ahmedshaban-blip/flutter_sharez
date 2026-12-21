import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/splash/controller/splash_cubit.dart';

/// One SplashCubit for the startup screen.
final splashCubitProvider = Provider<SplashCubit>((ref) {
  final cubit = SplashCubit();
  ref.onDispose(cubit.close);
  return cubit;
});
