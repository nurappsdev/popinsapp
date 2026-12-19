import 'package:flutter/material.dart';

/// Sky gradient + soft white clouds + yellow sparkles, like Figma.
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
            Color(0xFF9ADCF7),
            Color(0xFFB3E5FC),
            Color(0xFFE0F7FA),
            Color(0xFFDCF5D2),
          ],
          stops: [0, 0.35, 0.7, 1],
        ).createShader(rect),
    );

    // clouds: top-right (cut off, flat bottom), left-middle, right edge
    _cloud(
      canvas,
      Offset(size.width * 0.78, size.height * 0.10),
      size.width * 0.62,
    );
    _cloud(
      canvas,
      Offset(size.width * 0.10, size.height * 0.30),
      size.width * 0.52,
    );
    _cloud(
      canvas,
      Offset(size.width * 1.02, size.height * 0.34),
      size.width * 0.40,
    );

    // yellow 4-point sparkles
    _sparkle(canvas, Offset(size.width * 0.82, size.height * 0.16), 13);
    _sparkle(canvas, Offset(size.width * 0.88, size.height * 0.30), 16);
    _sparkle(canvas, Offset(size.width * 0.08, size.height * 0.42), 11);
    _sparkle(canvas, Offset(size.width * 0.20, size.height * 0.13), 9);
  }

  void _cloud(Canvas canvas, Offset center, double w) {
    final h = w * 0.34;
    final path = Path();
    // flat-bottom cloud made of bumps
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
      Paint()..color = Colors.black.withValues(alpha: 0.05),
    );
    canvas.drawPath(
      path,
      Paint()..color = Colors.white.withValues(alpha: 0.96),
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
