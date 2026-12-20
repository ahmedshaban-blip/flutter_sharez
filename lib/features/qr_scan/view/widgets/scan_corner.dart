import 'package:flutter/material.dart';

/// One bracket corner of the scan frame, rotated to its quarter.
class ScanCorner extends StatelessWidget {
  const ScanCorner({
    super.key,
    required this.color,
    required this.quarterTurns,
  });

  final Color color;
  final int quarterTurns;

  @override
  Widget build(BuildContext context) {
    return RotatedBox(
      quarterTurns: quarterTurns,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: color, width: 4),
            left: BorderSide(color: color, width: 4),
          ),
        ),
      ),
    );
  }
}
