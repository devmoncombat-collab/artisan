import 'package:flutter/material.dart';

class CategoryModel {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;

  const CategoryModel({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  });
}