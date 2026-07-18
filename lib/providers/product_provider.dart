import 'package:flutter/foundation.dart';

import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Product> _products = [];
  List<Product> _allProducts = [];

  List<Product> get products => _products;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      _allProducts = await _apiService.fetchProducts();
      _products = List<Product>.from(_allProducts);
    } catch (e) {
      debugPrint(e.toString());
    }

    _isLoading = false;
    notifyListeners();
  }

  void searchProducts(String keyword) {
    if (keyword.trim().isEmpty) {
      _products = List<Product>.from(_allProducts);
    } else {
      _products = _allProducts.where((Product product) {
        return product.title
            .toLowerCase()
            .contains(keyword.toLowerCase());
      }).toList();
    }

    notifyListeners();
  }

  // CREATE
  void addProduct(Product product) {
    _products.insert(0, product);
    _allProducts.insert(0, product);
    notifyListeners();
  }

  // UPDATE
  void updateProduct(Product updatedProduct) {
    int index = _products.indexWhere((p) => p.id == updatedProduct.id);

    if (index != -1) {
      _products[index] = updatedProduct;
    }

    index = _allProducts.indexWhere((p) => p.id == updatedProduct.id);

    if (index != -1) {
      _allProducts[index] = updatedProduct;
    }

    notifyListeners();
  }

  // DELETE
  void deleteProduct(int id) {
    _products.removeWhere((p) => p.id == id);
    _allProducts.removeWhere((p) => p.id == id);
    notifyListeners();
  }
}