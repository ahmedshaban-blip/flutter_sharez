import 'package:flutter/material.dart';
import 'package:flutter_sharez/core/theme/quvlox_palette.dart';

/// The Quvlox studio mark: a petrol tile, a white share arrow and the jade
/// corner bracket. The same shape as the app icon, drawn so it stays crisp at
/// any size.
class QuvloxMark extends StatelessWidget {
  const QuvloxMark({super.key, this.size = 26});

  final double size;

  @override
  Widget build(BuildContext context) {
    final palette = QuvloxPalette.of(context);
    final dark = palette.brightness == Brightness.dark;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _MarkPainter(
          tile: dark ? palette.jade : palette.petrol,
          arrow: dark ? palette.canvas : Colors.white,
          bracket: dark ? palette.canvas : palette.jade,
        ),
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  _MarkPainter({
    required this.tile,
    required this.arrow,
    required this.bracket,
  });

  final Color tile;
  final Color arrow;
  final Color bracket;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, s, s),
      Radius.circular(s * 0.22),
    );
    canvas.drawRRect(rrect, Paint()..color = tile);

    final stroke = Paint()
      ..color = arrow
      ..strokeWidth = s * 0.075
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final start = Offset(s * 0.27, s * 0.73);
    final end = Offset(s * 0.665, s * 0.335);
    canvas.drawLine(start, end, stroke);
    final dot = Paint()..color = arrow;
    canvas.drawCircle(start, s * 0.0375, dot);
    canvas.drawCircle(end, s * 0.0375, dot);

    final bracketPaint = Paint()
      ..color = bracket
      ..strokeWidth = s * 0.055
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final corner = Offset(s * 0.74, s * 0.245);
    final armEnd = Offset(s * 0.555, s * 0.245);
    final armDown = Offset(s * 0.74, s * 0.43);
    canvas.drawLine(armEnd, corner, bracketPaint);
    canvas.drawLine(corner, armDown, bracketPaint);
  }

  @override
  bool shouldRepaint(covariant _MarkPainter old) =>
      old.tile != tile || old.arrow != arrow || old.bracket != bracket;
}
