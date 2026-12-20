import 'package:flutter/material.dart';
import 'package:flutter_sharez/features/qr_scan/view/widgets/scan_corner.dart';

/// The four bracket corners that hold the scan frame together.
class ScanCorners extends StatelessWidget {
  const ScanCorners({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(top: 0, left: 0, child: ScanCorner(color: color, quarterTurns: 0)),
        Positioned(top: 0, right: 0, child: ScanCorner(color: color, quarterTurns: 1)),
        Positioned(bottom: 0, right: 0, child: ScanCorner(color: color, quarterTurns: 2)),
        Positioned(bottom: 0, left: 0, child: ScanCorner(color: color, quarterTurns: 3)),
      ],
    );
  }
}
