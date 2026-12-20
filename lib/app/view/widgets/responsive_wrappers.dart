import 'package:flutter/material.dart';
import 'package:flutter_sharez/shared/widget/responsive_wrapper.dart';
import 'package:responsive_framework/responsive_framework.dart';

class GlobalShadResponsiveWrapper extends StatelessWidget {
  final Widget child;

  const GlobalShadResponsiveWrapper({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBreakpoints.builder(
      child: ShadResponsiveProxyWrapper(child: child),
      breakpoints: [
        const Breakpoint(
            start: 0, end: 639, name: MOBILE), // TN + SM range (0-639px)
        const Breakpoint(
            start: 640, end: 1023, name: TABLET), // MD + LG range (640-1023px)
        const Breakpoint(
            start: 1024,
            end: 1535,
            name: DESKTOP), // XL + XXL range (1024-1535px)
        const Breakpoint(start: 1536, end: double.infinity, name: '4K'),
      ],
    );
  }
}

/// Proxy wrapper that ensures ShadResponsiveBuilder gets proper breakpoint context
class ShadResponsiveProxyWrapper extends StatelessWidget {
  final Widget child;

  const ShadResponsiveProxyWrapper({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return ResponsiveBreakPointWrapper(
          firstFrameWidget: Container(color: Colors.white),
          child: child,
        );
      },
    );
  }
}
