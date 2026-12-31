import 'package:flutter/material.dart';

class SafetyTip {
  final String category;
  final String title;
  final String description;
  final String actionStep;
  final IconData icon;

  const SafetyTip({
    required this.category,
    required this.title,
    required this.description,
    required this.actionStep,
    required this.icon,
  });
}
