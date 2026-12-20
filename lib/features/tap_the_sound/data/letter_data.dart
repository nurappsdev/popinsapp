import 'package:flutter/material.dart';

import '../domain/letter_item.dart';

/// Tap the Sound A-J data, exactly as in the Figma design.
/// Correct answer is the option that starts with the letter.
const List<LetterItem> tapTheSoundLetters = [
  LetterItem(
    letter: 'A',
    color: Color(0xFF43A047),
    left: LetterOption(name: 'Strawberry', emoji: '🍓'),
    right: LetterOption(name: 'Apple', emoji: '🍎'),
    correctName: 'Apple',
  ),
  LetterItem(
    letter: 'B',
    color: Color(0xFF1E88E5),
    left: LetterOption(name: 'Cat', emoji: '🐱'),
    right: LetterOption(name: 'Banana', emoji: '🍌'),
    correctName: 'Banana',
  ),
  LetterItem(
    letter: 'C',
    color: Color(0xFFFB8C00),
    left: LetterOption(name: 'Carrot', emoji: '🥕', imageAsset: 'assets/images/carrot.png'),
    right: LetterOption(name: 'Orange', emoji: '🍊', imageAsset: 'assets/images/orange.png'),
    correctName: 'Carrot',
  ),
  LetterItem(
    letter: 'D',
    color: Color(0xFFF4511E),
    left: LetterOption(name: 'Apple', emoji: '🍎'),
    right: LetterOption(name: 'Dog', emoji: '🐶'),
    correctName: 'Dog',
  ),
  LetterItem(
    letter: 'E',
    color: Color(0xFF43A047),
    left: LetterOption(name: 'Blueberry', emoji: '🫐'),
    right: LetterOption(name: 'Orange', emoji: '🍊', imageAsset: 'assets/images/orange.png'),
    correctName: 'Blueberry',
  ),
  LetterItem(
    letter: 'F',
    color: Color(0xFFEC407A),
    left: LetterOption(name: 'Blueberry', emoji: '🫐'),
    right: LetterOption(name: 'Fig', emoji: '🫒'),
    correctName: 'Fig',
  ),
  LetterItem(
    letter: 'G',
    color: Color(0xFFF9A825),
    left: LetterOption(name: 'Grapes', emoji: '🍇'),
    right: LetterOption(name: 'Apple', emoji: '🍎'),
    correctName: 'Grapes',
  ),
  LetterItem(
    letter: 'H',
    color: Color(0xFF8E24AA),
    left: LetterOption(name: 'Nut', emoji: '🌰'),
    right: LetterOption(name: 'Carrot', emoji: '🥕', imageAsset: 'assets/images/carrot.png'),
    correctName: 'Nut',
  ),
  LetterItem(
    letter: 'I',
    color: Color(0xFF29B6F6),
    left: LetterOption(name: 'Ice cream', emoji: '🍦'),
    right: LetterOption(name: 'Orange', emoji: '🍊', imageAsset: 'assets/images/orange.png'),
    correctName: 'Ice cream',
  ),
  LetterItem(
    letter: 'J',
    color: Color(0xFFFB8C00),
    left: LetterOption(name: 'Lemon', emoji: '🍋'),
    right: LetterOption(name: 'Jackfruit', emoji: '🍈'),
    correctName: 'Jackfruit',
  ),
];
