import 'package:flutter/material.dart';
import '../services/api_service.dart';

class UpdateProductScreen extends StatefulWidget {
  final dynamic product;

  const UpdateProductScreen({super.key, required this.product});

  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}

class _UpdateProductScreenState extends State<UpdateProductScreen> {
  late TextEditingController nameC, descC, priceC, imgC, catC;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    nameC = TextEditingController(text: widget.product['title']);
    descC = TextEditingController(text: widget.product['description']);
    priceC = TextEditingController(text: widget.product['price'].toString());
    imgC = TextEditingController(text: widget.product['image']);
    catC = TextEditingController(text: widget.product['category']);
  }

  @override
  void dispose() {
    nameC.dispose();
    descC.dispose();
    priceC.dispose();
    imgC.dispose();
    catC.dispose();
    super.dispose();
  }

  Widget _buildInput(
    String label,
    TextEditingController controller, {
    int lines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          maxLines: lines,
          keyboardType: label == "Price"
              ? TextInputType.number
              : TextInputType.text,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        const SizedBox(height: 15),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Product')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildInput("Product Name", nameC),
            _buildInput("Description", descC, lines: 3),
            _buildInput("Price", priceC),
            _buildInput("Image", imgC),
            _buildInput("Category", catC),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: () async {
                  if (nameC.text.isEmpty ||
                      descC.text.isEmpty ||
                      priceC.text.isEmpty ||
                      imgC.text.isEmpty ||
                      catC.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please fill all fields")),
                    );
                    return;
                  }

                  showDialog(
                    context: context,
                    builder: (c) =>
                        const Center(child: CircularProgressIndicator()),
                  );

                  try {
                    await _apiService.updateProduct(
                      id: widget.product['id'],
                      title: nameC.text,
                      price: priceC.text,
                      description: descC.text,
                      image: imgC.text,
                      category: catC.text,
                    );

                    Navigator.pop(context); // إغلاق Loading

                    final updatedProduct = {
                      "id": widget.product['id'],
                      "title": nameC.text,
                      "price": double.parse(priceC.text),
                      "description": descC.text,
                      "image": imgC.text,
                      "category": catC.text,
                    };

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Updated Successfully!")),
                    );

                    Navigator.pop(
                      context,
                      updatedProduct,
                    ); // إرجاع المنتج المحدث
                  } catch (e) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                },
                child: const Text(
                  "Update",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
