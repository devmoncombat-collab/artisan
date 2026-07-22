import 'package:artisanconnect/features/artisans/data/models/category_model.dart';
import 'package:artisanconnect/pages/artisans_liste.dart';
import 'package:flutter/material.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      const CategoryModel(
        title: 'Plomberie',
        icon: Icons.plumbing,
        iconColor: Color(0xFF2458FF),
        bgColor: Color(0xFFF3F6FF),
      ),
      const CategoryModel(
        title: 'Électricité',
        icon: Icons.bolt,
        iconColor: Color(0xFFFF9800),
        bgColor: Color(0xFFFFF7EB),
      ),
      const CategoryModel(
        title: 'Maçonnerie',
        icon: Icons.construction,
        iconColor: Color(0xFF16A34A),
        bgColor: Color(0xFFF0FDF4),
      ),
      const CategoryModel(
        title: 'Menuiserie',
        icon: Icons.handyman,
        iconColor: Color(0xFF8B5CF6),
        bgColor: Color(0xFFF5F3FF),
      ),
      const CategoryModel(
        title: 'Peinture',
        icon: Icons.format_paint,
        iconColor: Color(0xFFEC4899),
        bgColor: Color(0xFFFDF2F8),
      ),
      const CategoryModel(
        title: 'Soudure',
        icon: Icons.build,
        iconColor: Color(0xFFEF4444),
        bgColor: Color(0xFFFEF2F2),
      ),
      const CategoryModel(
        title: 'Couture',
        icon: Icons.content_cut,
        iconColor: Color(0xFF0EA5E9),
        bgColor: Color(0xFFF0F9FF),
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Catégories"),
        backgroundColor: const Color(0xFF1E3A5F),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Wrap(
          spacing: 18,
          runSpacing: 20,
          children: categories.map((category) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ArtisanListPage(category: category.title),
                  ),
                );
              },
              child: SizedBox(
                width: 80,
                child: Column(
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: category.bgColor,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Icon(
                        category.icon,
                        color: category.iconColor,
                        size: 30,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      category.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF333333),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}