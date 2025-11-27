import 'dart:convert';
import 'package:http/http.dart' as http;

class StockXService {
final String apiKey;
final String? accessToken; // Token OAuth2, si StockX te lo proporcionó
final String _baseUrl = '[https://gateway.stockx.com/api/v2/search](https://gateway.stockx.com/api/v2/search)';

StockXService({required this.apiKey, this.accessToken});

Future<ProductResponse> fetchProducts({String query = 'nike', int limit = 20}) async {
try {
final uri = Uri.parse('$_baseUrl?query=$query&limit=$limit');
  // Construir headers
  final headers = <String, String>{
    'x-api-key': apiKey,
    'Accept': 'application/json',
    'Content-Type': 'application/json',
    'User-Agent': 'StockX/3.0', // Simula la app oficial
  };

  // Si StockX te proporcionó un token OAuth2, añadirlo
  if (accessToken != null) {
    headers['Authorization'] = 'Bearer $accessToken';
  }

  print('🔍 Conectando a StockX...');
  print('URL: $uri');
  print('Headers: $headers');

  final response = await http.get(uri, headers: headers).timeout(const Duration(seconds: 15));

  print('📡 Status Code: ${response.statusCode}');
  print('📄 Response Body (primeros 200 chars): ${response.body.substring(0, response.body.length > 200 ? 200 : response.body.length)}');

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return ProductResponse.fromJson(data);
  } else if (response.statusCode == 403) {
    throw Exception('Acceso denegado (403). Verifica API Key y token OAuth.');
  } else if (response.statusCode == 401) {
    throw Exception('No autorizado (401). Verifica tu token OAuth.');
  } else {
    throw Exception('Error ${response.statusCode}: ${response.reasonPhrase}');
  }
} catch (e) {
  print('❌ Error completo: $e');
  throw Exception('Error de conexión: $e');
}

}
}

// Modelo de respuesta simplificado
class ProductResponse {
final List<Product> products;

ProductResponse({required this.products});

factory ProductResponse.fromJson(Map<String, dynamic> json) {
final List<Product> productsList = [];
if (json['Products'] != null && json['Products'] is List) {
for (var item in json['Products']) {
try {
productsList.add(Product.fromJson(item));
} catch (e) {
print('Error procesando producto: $e');
}
}
}
return ProductResponse(products: productsList);
}
}

// Modelo Product simplificado
class Product {
final String id;
final String name;
final String imageUrl;
final double? price;

Product({required this.id, required this.name, required this.imageUrl, this.price});

factory Product.fromJson(Map<String, dynamic> json) {
return Product(
id: json['id']?.toString() ?? '',
name: json['name'] ?? 'Sin nombre',
imageUrl: json['media']?['imageUrl'] ?? '[https://via.placeholder.com/400](https://via.placeholder.com/400)',
price: (json['market']?['lowestAsk'] as num?)?.toDouble(),
);
}

String get priceFormatted {
  if (price == null) return 'Precio no disponible';
  return '\$${price!.toStringAsFixed(2)}';
}
}
