import 'package:flutter/material.dart';

/// Screenshot background: light cyan top -> mint/light green middle ->
/// bright green bottom, with soft clouds, sparkles and a darker green
/// wave footer at the very bottom.
class SkyBackground extends StatelessWidget {
  const SkyBackground({super.key});
  @override
  Widget build(BuildContext context) {
    return Positioned.fill(child: CustomPaint(painter: _SkyPainter()));
  }
}

class _SkyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFA8E6E0), // light cyan top
            Color(0xFFB5EAD7), // mint
            Color(0xFFA9E5A0), // light green middle
            Color(0xFF7ED957), // bright green lower
            Color(0xFF58C94C), // bright green bottom
          ],
          stops: [0, 0.32, 0.58, 0.82, 1],
        ).createShader(rect),
    );

    // soft clouds (subtle, top area like Figma)
    _cloud(
      canvas,
      Offset(size.width * 0.82, size.height * 0.09),
      size.width * 0.58,
    );
    _cloud(
      canvas,
      Offset(size.width * 0.08, size.height * 0.27),
      size.width * 0.46,
    );
    _cloud(
      canvas,
      Offset(size.width * 1.04, size.height * 0.32),
      size.width * 0.36,
    );

    // yellow 4-point sparkles
    _sparkle(canvas, Offset(size.width * 0.84, size.height * 0.16), 12);
    _sparkle(canvas, Offset(size.width * 0.10, size.height * 0.40), 10);
    _sparkle(canvas, Offset(size.width * 0.20, size.height * 0.12), 8);

    // green wave footer: light wave behind, darker wave in front
    _wave(canvas, size, size.height * 0.885, 26, const Color(0xFF4FC94A));
    _wave(canvas, size, size.height * 0.925, 30, const Color(0xFF35B73E));
  }

  void _wave(Canvas canvas, Size size, double top, double amp, Color color) {
    final path = Path()
      ..moveTo(0, top + amp * 0.4)
      ..quadraticBezierTo(
        size.width * 0.25,
        top - amp,
        size.width * 0.52,
        top + amp * 0.25,
      )
      ..quadraticBezierTo(
        size.width * 0.78,
        top + amp * 1.15,
        size.width,
        top - amp * 0.25,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  void _cloud(Canvas canvas, Offset center, double w) {
    final h = w * 0.34;
    final path = Path();
    path.moveTo(center.dx - w / 2, center.dy + h / 2);
    path.arcToPoint(
      Offset(center.dx - w * 0.28, center.dy - h * 0.25),
      radius: Radius.circular(w * 0.20),
      clockwise: true,
    );
    path.arcToPoint(
      Offset(center.dx + w * 0.05, center.dy - h / 2),
      radius: Radius.circular(w * 0.24),
      clockwise: true,
    );
    path.arcToPoint(
      Offset(center.dx + w * 0.34, center.dy - h * 0.18),
      radius: Radius.circular(w * 0.19),
      clockwise: true,
    );
    path.arcToPoint(
      Offset(center.dx + w / 2, center.dy + h / 2),
      radius: Radius.circular(w * 0.16),
      clockwise: true,
    );
    path.close();
    canvas.drawPath(
      path.shift(const Offset(0, 4)),
      Paint()..color = Colors.black.withValues(alpha: 0.04),
    );
    canvas.drawPath(
      path,
      Paint()..color = Colors.white.withValues(alpha: 0.85),
    );
  }

  void _sparkle(Canvas canvas, Offset c, double r) {
    final path = Path()
      ..moveTo(c.dx, c.dy - r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx + r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy + r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx - r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy - r)
      ..close();
    canvas.drawPath(path, Paint()..color = const Color(0xFFFFC107));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
