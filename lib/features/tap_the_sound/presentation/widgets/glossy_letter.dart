import 'package:flutter/material.dart';

/// Big glossy balloon letter like Figma: gradient fill, dark 3D edge,
/// white glossy highlights and a sparkle.
class GlossyLetter extends StatelessWidget {
  const GlossyLetter({required this.letter, required this.color, super.key});
  final String letter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    final light = Color.lerp(color, const Color(0xFFB3E5FC), 0.45)!;
    final mid = color;
    final dark = Color.lerp(color, Colors.black, 0.35)!;
    final letterSize = (width * 0.41).clamp(132.0, 180.0);
    TextStyle base(Color c) => TextStyle(
      fontSize: letterSize,
      height: 1,
      fontWeight: FontWeight.w900,
      color: c,
      letterSpacing: -2,
    );
    return SizedBox(
      width: (width * 0.56).clamp(190.0, 250.0),
      height: (height * 0.23).clamp(168.0, 220.0),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // soft glow
          Container(
            width: 190,
            height: 190,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.white.withValues(alpha: 0.55),
                  Colors.white.withValues(alpha: 0),
                ],
              ),
            ),
          ),
          // 3D dark edge layers (offset bottom-right)
          for (final o in const [
            Offset(5, 6),
            Offset(4, 5),
            Offset(3, 4),
            Offset(2, 3),
          ])
            Transform.translate(
              offset: o,
              child: Text(letter, style: base(dark)),
            ),
          // gradient face
          ShaderMask(
            shaderCallback: (b) => LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomCenter,
              colors: [light, mid, Color.lerp(mid, Colors.black, 0.18)!],
              stops: const [0, 0.45, 1],
            ).createShader(b),
            child: Text(letter, style: base(Colors.white)),
          ),
          // top curved glossy highlight
          Positioned(
            top: 28,
            left: 62,
            child: Transform.rotate(
              angle: -0.12,
              child: Container(
                width: 78,
                height: 20,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          // left oval highlight
          Positioned(
            top: 62,
            left: 52,
            child: Transform.rotate(
              angle: 0.25,
              child: Container(
                width: 16,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          // small lower highlight
          Positioned(
            bottom: 48,
            right: 62,
            child: Transform.rotate(
              angle: -0.5,
              child: Container(
                width: 12,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          // sparkle near top-right
          const Positioned(
            top: 34,
            right: 58,
            child: Icon(Icons.auto_awesome, color: Colors.white, size: 22),
          ),
        ],
      ),
    );
  }
}
