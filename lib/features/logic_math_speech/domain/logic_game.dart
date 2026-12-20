import 'package:flutter/material.dart';

class LogicGame {
  const LogicGame({
    required this.name,
    required this.tag,
    required this.level,
    required this.subtitle,
    required this.imageAsset,
    required this.fallbackAsset,
    required this.color,
    required this.points,
    required this.stars,
  });

  final String name;
  final String tag;
  final String level;
  final String subtitle;
  final String imageAsset;
  final String fallbackAsset;
  final Color color;
  final int points;
  final int stars;
}
