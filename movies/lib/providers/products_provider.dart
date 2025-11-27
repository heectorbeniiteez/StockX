import 'package:flutter/material.dart';
import 'package:movies_app/models/product.dart';
import 'package:movies_app/services/stockx_service.dart';

class ProductsProvider extends ChangeNotifier {
  final StockXService _stockXService;

  ProductsProvider({required StockXService stockXService})
      : _stockXService = stockXService;

  List<Product> products = [];
  List<Product> filteredProducts = [];
  bool isLoading = false;
  String? errorMessage;
  String searchQuery = '';

  Future<void> loadProducts() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _stockXService.fetchProducts();
      products = response.products;
      filteredProducts = products;
    } catch (e) {
      errorMessage = 'Error al cargar productos: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void searchProducts(String query) {
    searchQuery = query;
    if (query.isEmpty) {
      filteredProducts = products;
    } else {
      filteredProducts = products
          .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void sortByPrice({bool ascending = true}) {
    filteredProducts.sort((a, b) {
      final priceA = a.price ?? double.infinity;
      final priceB = b.price ?? double.infinity;
      return ascending ? priceA.compareTo(priceB) : priceB.compareTo(priceA);
    });
    notifyListeners();
  }

  Future<void> refreshProducts() async {
    await loadProducts();
  }
}
