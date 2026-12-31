import 'package:flutter/material.dart';

class TrafficRule {
  final String title;
  final String explanation;
  final String example;
  final String safetyTip;
  final String penalty;
  final IconData icon;

  const TrafficRule({
    required this.title,
    required this.explanation,
    required this.example,
    required this.safetyTip,
    required this.penalty,
    required this.icon,
  });
}
