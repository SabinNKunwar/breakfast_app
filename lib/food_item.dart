import 'package:flutter/material.dart';

class FoodItem {
  final String title;
  final String image;
  final String level;
  final String duration;
  final String category;
  final String? kcal;
  final Color? color;

  const FoodItem({
    required this.title,
    required this.image,
    required this.level,
    required this.duration,
    required this.category,
    this.kcal,
    this.color,
  });
}
