class Product {
  final String id;
  final String name;
  final String imageUrl;
  final String? description;
  final double? price;
  final String? brand;
  final String? colorway;
  final String? retailPrice;

  Product({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.description,
    this.price,
    this.brand,
    this.colorway,
    this.retailPrice,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? 'Sin nombre',
      imageUrl: _extractImageUrl(json),
      description: json['description'],
      price: _extractPrice(json),
      brand: json['brand'],
      colorway: json['colorway'],
      retailPrice: json['retailPrice']?.toString(),
    );
  }

  static String _extractImageUrl(Map<String, dynamic> json) {
    try {
      if (json['media'] != null && json['media']['imageUrl'] != null) {
        return json['media']['imageUrl'];
      }
      if (json['media'] != null && json['media']['thumbUrl'] != null) {
        return json['media']['thumbUrl'];
      }
      return 'https://via.placeholder.com/400x400?text=No+Image';
    } catch (_) {
      return 'https://via.placeholder.com/400x400?text=No+Image';
    }
  }

  static double? _extractPrice(Map<String, dynamic> json) {
    try {
      if (json['market'] != null && json['market']['lowestAsk'] != null) {
        return (json['market']['lowestAsk'] as num).toDouble();
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  String get priceFormatted {
    if (price == null) return 'Precio no disponible';
    return '\$${price!.toStringAsFixed(2)}';
  }

  String get shortName {
    if (name.length > 50) {
      return '${name.substring(0, 47)}...';
    }
    return name;
  }
}