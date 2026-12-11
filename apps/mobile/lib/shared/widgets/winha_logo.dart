import 'package:flutter/material.dart';

/// Custom-drawn Winha shopping-bag + location-pin emblem,
/// paired with Arabic/English wordmark so the brand mark remains crisp at any DPI.
class WinhaLogo extends StatelessWidget {
  const WinhaLogo({
    super.key,
    this.color = const Color(0xFFEFE3CE),
    this.size = 76,
    this.showWordmark = true,
    this.wordmarkText = 'وينها',
  });

  final Color color;
  final double size;
  final bool showWordmark;
  final String wordmarkText;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomPaint(
          size: Size(size, size),
          painter: _WinhaShoppingPinPainter(color: color),
        ),
        if (showWordmark) ...[
          const SizedBox(height: 6),
          Text(
            wordmarkText,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: size * 0.62,
              fontWeight: FontWeight.w800,
              color: color,
              height: 1.0,
            ),
          ),
        ],
      ],
    );
  }
}

class _WinhaShoppingPinPainter extends CustomPainter {
  const _WinhaShoppingPinPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 64.0;
    final sy = size.height / 64.0;

    canvas.save();
    canvas.scale(sx, sy);

    // 1. Shopping bag handle arch
    final handlePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.6
      ..strokeCap = StrokeCap.round;

    final handlePath = Path()
      ..moveTo(22, 24)
      ..lineTo(22, 18)
      ..cubicTo(22, 12.2, 26.5, 8, 32, 8)
      ..cubicTo(37.5, 8, 42, 12.2, 42, 18)
      ..lineTo(42, 24);
    canvas.drawPath(handlePath, handlePaint);

    // 2. Shopping bag body with location pin cutout inside
    final bagPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final bagBody = Path()
      ..moveTo(14.5, 22.5)
      ..lineTo(49.5, 22.5)
      ..cubicTo(51.3, 22.5, 52.6, 23.8, 52.8, 25.6)
      ..lineTo(55, 50)
      ..cubicTo(55.3, 53.3, 52.7, 56, 49.4, 56)
      ..lineTo(14.6, 56)
      ..cubicTo(11.3, 56, 8.7, 53.3, 9, 50)
      ..lineTo(11.2, 25.6)
      ..cubicTo(11.4, 23.8, 12.7, 22.5, 14.5, 22.5)
      ..close();

    // Location pin teardrop cutout centered in the bag
    const cx = 32.0;
    const cy = 37.0;
    const r = 8.4;

    final pinCutout = Path()
      ..moveTo(cx, cy + r * 1.55)
      ..cubicTo(
        cx - r * 1.2,
        cy + r * 0.55,
        cx - r,
        cy - r * 0.98,
        cx,
        cy - r,
      )
      ..cubicTo(
        cx + r,
        cy - r * 0.98,
        cx + r * 1.2,
        cy + r * 0.55,
        cx,
        cy + r * 1.55,
      )
      ..close();

    final clearPaint = Paint()
      ..blendMode = BlendMode.clear
      ..style = PaintingStyle.fill;

    canvas.saveLayer(const Rect.fromLTWH(0, 0, 64, 64), Paint());
    canvas.drawPath(bagBody, bagPaint);
    canvas.drawPath(pinCutout, clearPaint);
    canvas.restore();

    // 3. Solid inner dot inside the location pin
    canvas.drawCircle(const Offset(cx, cy - 0.5), 3.3, bagPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _WinhaShoppingPinPainter oldDelegate) =>
      oldDelegate.color != color;
}
