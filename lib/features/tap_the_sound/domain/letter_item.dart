import 'package:flutter/material.dart';

class LetterOption {
  const LetterOption({required this.name, required this.emoji, this.imageAsset});

  final String name;
  final String emoji;
  final String? imageAsset;
}

class LetterItem {
  const LetterItem({
    required this.letter,
    required this.color,
    required this.left,
    required this.right,
    required this.correctName,
  });

  final String letter;
  final Color color;
  final LetterOption left;
  final LetterOption right;
  final String correctName;

  String get question =>
      'Can you tap the one that starts with "${letter.toUpperCase()}"?';

  bool isCorrect(LetterOption option) => option.name == correctName;
}
