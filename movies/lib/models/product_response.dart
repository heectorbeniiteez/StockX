import 'product.dart';

class ProductResponse {
  final List<Product> products;
  final int? total;

  ProductResponse({
    required this.products,
    this.total,
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) {
    final List<Product> productsList = [];
    if (json['Products'] != null && json['Products'] is List) {
      for (var item in json['Products']) {
        try {
          productsList.add(Product.fromJson(item));
        } catch (_) {}
      }
    }
    return ProductResponse(
      products: productsList,
      total: json['total'],
    );
  }
}
