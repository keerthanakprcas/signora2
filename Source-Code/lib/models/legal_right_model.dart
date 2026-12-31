import 'package:flutter/material.dart';

class LegalRight {
  final String category;
  final String title;
  final String explanation;
  final String example;
  final String lawReference;
  final IconData icon;

  const LegalRight({
    required this.category,
    required this.title,
    required this.explanation,
    required this.example,
    required this.lawReference,
    required this.icon,
  });
}
