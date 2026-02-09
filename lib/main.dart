import 'package:app_sotre_2/screens/Categories.dart';
import 'package:app_sotre_2/screens/add_product.dart';
import 'package:app_sotre_2/screens/cart.dart';
import 'package:app_sotre_2/screens/home.dart';
import 'package:app_sotre_2/screens/profile.dart';
import 'package:flutter/material.dart';
// تأكد من استيراد مسارات ملفاتك بشكل صحيح

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Store App',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF0D569B),
      ),
      home: const MainWrapper(),
    );
  }
}

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _selectedIndex = 0;

  // ✅ حل الـ RangeError: القائمة تحتوي الآن على 5 عناصر لتطابق الأيقونات الخمس
  final List<Widget> _pages = [
    const HomeScreen(), // Index 0
    CategoriesScreen(), // Index 1
    const AddProductScreen(), // Index 2
    const CartScreen(), // Index 3
    const ProfileScreen(), // Index 4
  ];

  // دالة لتغيير عنوان الـ AppBar بناءً على الصفحة النشطة
  String _getTitle() {
    switch (_selectedIndex) {
      case 0:
        return 'New Trend';
      case 1:
        return 'Categories';
      case 2:
        return 'Add Product';
      case 3:
        return 'Cart';
      case 4:
        return 'Profile';
      default:
        return 'Store';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔵 الـ AppBar المركزي يمنع تكرار العنوان
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D569B),
        elevation: 0,
        centerTitle: true,
        title: Text(
          _getTitle(),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        // أيقونة السلة تظهر فقط في الصفحة الرئيسية
        actions: _selectedIndex == 0
            ? [
                IconButton(
                  icon: const Icon(
                    Icons.shopping_cart_outlined,
                    color: Colors.white,
                  ),
                  onPressed: () {},
                ),
              ]
            : null,
      ),

      // محتوى الصفحة الحالية بناءً على الاختيار
      body: _pages[_selectedIndex],

      // 📱 شريط التنقل السفلي المركزي
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType
            .fixed, // يضمن توزيع الأيقونات الخمس بشكل سليم
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF0D569B),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index; // تغيير الصفحة عند الضغط
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined),
            label: 'Add',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
