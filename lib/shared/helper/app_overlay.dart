import 'package:flutter/material.dart';

/// Owns the overlay entry and progress animation a screen puts on top of
/// itself while it waits, so the widget that shows it can be thrown away
/// without leaking either.
class AppOverlayController {
  OverlayEntry? _entry;
  AnimationController? _animation;

  void show({
    required BuildContext context,
    required WidgetBuilder builder,
  }) {
    _entry = OverlayEntry(
      builder: (context) => SafeArea(
        child: Builder(builder: builder),
      ),
    );
    Overlay.of(context).insert(_entry!);
  }

  void showProgress({
    required BuildContext context,
    required TickerProvider vsync,
  }) {
    _animation = AnimationController(vsync: vsync, value: 0);
    show(
      context: context,
      builder: (context) => ColoredBox(
        color: Colors.black54,
        child: Center(
          child: AnimatedBuilder(
            animation: _animation!.view,
            builder: (BuildContext context, Widget? child) {
              return CircularProgressIndicator(value: _animation?.value);
            },
          ),
        ),
      ),
    );
  }

  set progress(double value) => _animation?.value = value;

  void hide() {
    _entry?.remove();
    _entry = null;
    _animation?.dispose();
    _animation = null;
  }
}
