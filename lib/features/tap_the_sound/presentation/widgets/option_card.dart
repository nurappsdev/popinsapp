import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/letter_item.dart';

enum OptionState { idle, correct, wrong }

/// White rounded card like screenshot: cute illustration center,
/// light grey pill label below with first letter orange/red,
/// soft shadow and light green bottom edge.
class OptionCard extends StatelessWidget {
  const OptionCard({
    required this.option,
    required this.state,
    required this.onTap,
    required this.highlightColor,
    this.showBigName = false,
    this.showLabel = false,
    super.key,
  });

  final LetterOption option;
  final OptionState state;
  final VoidCallback onTap;
  final Color highlightColor;
  final bool showBigName;

  /// The name label under the picture stays hidden while the child is
  /// guessing, and only animates in after the correct picture is tapped.
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    final borderColor = switch (state) {
      OptionState.correct => AppColors.green,
      OptionState.wrong => Colors.redAccent,
      OptionState.idle => Colors.white,
    };
    final name = option.name;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedScale(
          scale: state == OptionState.correct ? 1.06 : 1.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.elasticOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: (height * 0.22).clamp(164.0, 216.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: borderColor, width: 4),
              boxShadow: [
                // light green bottom edge
                const BoxShadow(
                  color: Color(0xFFB9D97A),
                  offset: Offset(0, 7),
                  blurRadius: 0,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.14),
                  blurRadius: 14,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    width * 0.03,
                    height * 0.016,
                    width * 0.03,
                    height * 0.016,
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Center(
                          child: option.imageAsset != null
                              ? Image.asset(
                                  option.imageAsset!,
                                  height: (height * 0.12).clamp(84.0, 118.0),
                                  fit: BoxFit.contain,
                                )
                              : Text(
                                  option.emoji,
                                  style: const TextStyle(fontSize: 78),
                                ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Name label: hidden while guessing (picture only),
                      // pops in with animation once the correct one is
                      // tapped. Space is reserved so the card does not jump.
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 450),
                        switchInCurve: Curves.elasticOut,
                        transitionBuilder: (child, animation) =>
                            ScaleTransition(
                              scale: animation,
                              child: FadeTransition(
                                opacity: animation,
                                child: child,
                              ),
                            ),
                        child: showLabel
                            ? Container(
                                key: const ValueKey('label'),
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 9,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEEF2F3),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: RichText(
                                  textAlign: TextAlign.center,
                                  text: TextSpan(
                                    style: const TextStyle(
                                      color: Color(0xFF263238),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: name.substring(0, 1),
                                        style: const TextStyle(
                                          color: Color(0xFFF4511E),
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                      TextSpan(text: name.substring(1)),
                                    ],
                                  ),
                                ),
                              )
                            : const SizedBox(
                                key: ValueKey('no-label'),
                                height: 40,
                              ),
                      ),
                    ],
                  ),
                ),
                if (showBigName)
                  Positioned(
                    top: -34,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0.4, end: 1),
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.elasticOut,
                        builder: (context, scale, child) =>
                            Transform.scale(scale: scale, child: child),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF2933B),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: const Color(0xFFFEF9C3),
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Text(
                            name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                if (state == OptionState.correct)
                  const Positioned(
                    top: 8,
                    right: 8,
                    child: Icon(
                      Icons.check_circle,
                      color: AppColors.green,
                      size: 30,
                    ),
                  ),
                if (state == OptionState.wrong)
                  const Positioned(
                    top: 8,
                    right: 8,
                    child: Icon(
                      Icons.cancel,
                      color: Colors.redAccent,
                      size: 30,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
