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
    super.key,
  });

  final LetterOption option;
  final OptionState state;
  final VoidCallback onTap;
  final Color highlightColor;

  @override
  Widget build(BuildContext context) {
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
            height: 196,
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
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
                  child: Column(
                    children: [
                      Expanded(
                        child: Center(
                          child: Text(
                            option.emoji,
                            style: const TextStyle(fontSize: 78),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // light grey pill label
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 9),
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
                      ),
                    ],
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
