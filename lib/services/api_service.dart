import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {
  Future<List<Product>> fetchProducts() async {
    List<String> categories = [
      "smartphones",
      "laptops",
    ];

    List<Product> allProducts = [];

    for (String category in categories) {
      final response = await http.get(
        Uri.parse("https://dummyjson.com/products/category/$category"),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        List products = data["products"];

        allProducts.addAll(
          products.map((e) => Product.fromJson(e)).toList(),
        );
      }
    }

    return allProducts;
  }
}