import 'package:flutter/material.dart';

class InspirationModel {
  final String title;
  final String category;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;

  const InspirationModel({
    required this.title,
    required this.category,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  });
}