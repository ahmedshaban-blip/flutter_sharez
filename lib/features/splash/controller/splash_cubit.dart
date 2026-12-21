import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sharez/features/splash/state/splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Holds the two gates the splash waits on, so the app is only entered when
/// the animation has finished and startup is ready, in either order.
class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(const SplashState());

  void animationFinished() => emit(state.copyWith(animationDone: true));

  void appReady(ProviderContainer container) =>
      emit(state.copyWith(appReady: true, container: container));

  void failed() => emit(state.copyWith(failed: true));

  void retry() => emit(state.copyWith(failed: false));
}
