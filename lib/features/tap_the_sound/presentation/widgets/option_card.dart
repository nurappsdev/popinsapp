import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/letter_item.dart';

enum OptionState { idle, correct, wrong }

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
      OptionState.idle => Colors.transparent,
    };

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedScale(
          scale: state == OptionState.correct ? 1.06 : 1.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.elasticOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: 140,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: borderColor, width: 4),
              boxShadow: [
                BoxShadow(
                  color: AppColors.green.withValues(alpha: 0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
                const BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Center(
                  child: Text(
                    option.emoji,
                    style: const TextStyle(fontSize: 72),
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
