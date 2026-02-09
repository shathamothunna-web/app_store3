import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = 'https://fakestoreapi.com/products';

  // جلب جميع المنتجات
  Future<List<dynamic>> fetchProducts() async {
    final response = await http.get(Uri.parse(_baseUrl));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load products');
    }
  }

  // جلب منتجات حسب التصنيف
  Future<List<dynamic>> fetchProductsByCategory(String category) async {
    final encodedCategory = Uri.encodeComponent(category);
    final response = await http.get(
      Uri.parse('$_baseUrl/category/$encodedCategory'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load category products');
    }
  }

  // إضافة منتج جديد (POST)
  Future<Map<String, dynamic>> addProduct({
    required String title,
    required String price,
    required String description,
    required String image,
    required String category,
  }) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "title": title,
        "price": double.tryParse(price) ?? 0.0,
        "description": description,
        "image": image,
        "category": category,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to add product');
    }
  }

  // تحديث منتج (PUT)
  Future<void> updateProduct({
    required int id,
    required String title,
    required String price,
    required String description,
    required String image,
    required String category,
  }) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "title": title,
        "price": double.tryParse(price) ?? 0.0,
        "description": description,
        "image": image,
        "category": category,
      }),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to update product');
    }
  }
}
