import 'package:flutter/material.dart';
import 'package:app_sotre_2/screens/category_product.dart';

class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key});

  // قائمة الفئات مع تحسين التنسيق (Capitalization)
  final List<String> categories = [
    "Electronics",
    "Jewelery",
    "Men's Clothing",
    "Women's Clothing",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // خلفية بيضاء كما في الصورة

      body: ListView.separated(
        itemCount: categories.length,
        // إضافة الفواصل بين العناصر لتطابق الصورة
        separatorBuilder: (context, index) => const Divider(
          height: 1,
          thickness: 1,
          color: Color(0xFFEEEEEE),
          indent: 15, // إزاحة بسيطة للخط ليطابق التصميم
        ),
        itemBuilder: (context, index) {
          final category = categories[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 8,
            ),
            title: Text(
              category,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      CategoryProductsScreen(category: category.toLowerCase()),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
