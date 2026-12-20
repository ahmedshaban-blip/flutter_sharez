import 'package:flutter/material.dart';
import 'package:flutter_sharez/features/qr_scan/view/widgets/scan_corners.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The target a QR has to land in: brackets, and a line sweeping down it until
/// a code is read.
class ScanFrame extends StatelessWidget {
  const ScanFrame({super.key, required this.color, required this.found});

  final Color color;
  final bool found;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 250,
        height: 250,
        decoration: BoxDecoration(
          border: Border.all(
            color: found ? Colors.green : color,
            width: 4,
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Stack(
          children: [
            ScanCorners(color: found ? Colors.green : color),
            if (!found)
              Container(
                width: double.infinity,
                height: 2,
                color: color.withValues(alpha: 0.5),
              )
                  .animate(onPlay: (controller) => controller.repeat())
                  .moveY(
                      begin: 0,
                      end: 248,
                      duration: 2.seconds,
                      curve: Curves.easeInOut)
                  .fadeOut(delay: 1.8.seconds),
          ],
        ),
      )
          .animate(target: found ? 1 : 0)
          .scale(
              begin: const Offset(1, 1),
              end: const Offset(1.1, 1.1),
              duration: 200.ms)
          .then()
          .shake(duration: 200.ms),
    );
  }
}
