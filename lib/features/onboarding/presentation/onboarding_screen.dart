import 'package:flutter/material.dart';

import '../../../core/services/tts_service.dart';
import '../../auth/presentation/create_account_screen.dart';
import '../../home/presentation/home_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({required this.ttsService, super.key});

  final TtsService ttsService;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: (width * 0.035).clamp(12.0, 20.0),
          ),
          child: Column(
            children: [
              SizedBox(height: height * 0.008),
              _Collage(collageHeight: (height * 0.5).clamp(330.0, 460.0)),
              SizedBox(height: height * 0.035),
              Text(
                'Play, Learn, & Grow',
                style: TextStyle(
                  fontFamily: 'Fredoka',
                  fontSize: (width * 0.08).clamp(28.0, 34.0),
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFF147514),
                ),
              ),
              SizedBox(height: height * 0.014),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: Text(
                  'Turn every game into a fun learning adventure.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17.5,
                    height: 1.35,
                    color: Colors.black87,
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.07),
                child: Column(
                  children: [
                    _GradientButton(
                      label: "Let's Get Start",
                      colors: const [Color(0xFF60D21A), Color(0xFF09A625)],
                      onTap: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => HomeScreen(ttsService: ttsService),
                        ),
                      ),
                    ),
                    SizedBox(height: height * 0.018),
                    _GradientButton(
                      label: 'Create Account',
                      colors: const [Color(0xFFFEC28A), Color(0xFFF2933B)],
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              CreateAccountScreen(ttsService: ttsService),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.045),
            ],
          ),
        ),
      ),
    );
  }
}

class _Collage extends StatelessWidget {
  const _Collage({required this.collageHeight});

  final double collageHeight;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    // Exact Figma frame 402 wide; scale every position from it.
    final k = (width - width * 0.07) / 402;
    double x(double v) => v * k;
    const grad = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFFFFFFFF), Color(0xFF60D21A)],
    );
    return SizedBox(
      height: x(417),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Left Play & Learn card: 172x336, bottom radius 44.
          Positioned(
            left: x(19),
            top: 0,
            width: x(172),
            height: x(336),
            child: Container(
              decoration: BoxDecoration(
                gradient: grad,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(x(44)),
                  bottomRight: Radius.circular(x(44)),
                ),
              ),
            ),
          ),
          Positioned(
            left: x(36),
            top: x(88),
            child: Text(
              'Play &\nLearn!',
              style: TextStyle(
                fontFamily: 'Fredoka',
                fontSize: x(28),
                fontWeight: FontWeight.w900,
                color: Colors.white,
                height: 1.05,
              ),
            ),
          ),
          // Pedestal ellipses under dinosaur.
          Positioned(
            left: x(36),
            top: x(263),
            child: Container(
              width: x(137),
              height: x(62),
              decoration: const BoxDecoration(
                color: Color(0xFFD9D9D9),
                borderRadius: BorderRadius.all(Radius.elliptical(80, 32)),
              ),
            ),
          ),
          Positioned(
            left: x(36),
            top: x(256),
            child: Container(
              width: x(137),
              height: x(62),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.elliptical(80, 32)),
              ),
            ),
          ),
          Positioned(
            left: x(36),
            top: x(163),
            child: Image.asset(
              'assets/images/onboard_dino.png',
              width: x(140),
              height: x(151),
              fit: BoxFit.contain,
            ),
          ),
          // Games pill: rounded left, squared bottom-right.
          Positioned(
            left: x(19),
            top: x(356),
            width: x(173),
            height: x(61),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF147514),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(x(100)),
                  bottomLeft: Radius.circular(x(100)),
                  topRight: Radius.circular(x(32)),
                ),
              ),
              child: Row(
                children: [
                  SizedBox(width: x(7)),
                  Container(
                    width: x(48),
                    height: x(48),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF2933B),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.emoji_events,
                      size: x(29),
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: x(8)),
                  Text(
                    'Games !',
                    style: TextStyle(
                      fontFamily: 'Fredoka',
                      fontSize: x(24),
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Take Challenge band behind robot card bottom.
          Positioned(
            left: x(211),
            top: x(150),
            width: x(172),
            height: x(83),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF60D21A),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(x(32)),
                ),
              ),
            ),
          ),
          // Robot card.
          Positioned(
            left: x(211),
            top: 0,
            width: x(172),
            height: x(183),
            child: Container(
              decoration: BoxDecoration(
                gradient: grad,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(x(32)),
                ),
                border: Border.all(color: Colors.white, width: x(5)),
              ),
            ),
          ),
          Positioned(
            left: x(249),
            top: x(31),
            child: Image.asset(
              'assets/images/onboard_robot.png',
              width: x(110),
              height: x(129),
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            left: x(230),
            top: x(196),
            width: x(141),
            child: Text(
              'Take Challenge',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Fredoka',
                fontSize: x(20),
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
          // Kangaroo card.
          Positioned(
            left: x(211),
            top: x(253),
            width: x(172),
            height: x(164),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(x(32)),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF60D21A).withValues(alpha: 0.5),
                    blurRadius: x(12),
                    offset: Offset(0, x(4)),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: x(247),
            top: x(280),
            child: Image.asset(
              'assets/images/onboard_kangaroo.png',
              width: x(100),
              height: x(111),
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}

class _GradientButton extends StatelessWidget {
  const _GradientButton({
    required this.label,
    required this.colors,
    required this.onTap,
  });

  final String label;
  final List<Color> colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: colors.last.withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
