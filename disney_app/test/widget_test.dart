import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movies_app/main.dart';
import 'package:movies_app/providers/characters_provider.dart';
import 'package:movies_app/models/product.dart';
import 'package:movies_app/models/product_response.dart';
import 'package:movies_app/services/disney_service.dart';

/// Mock del servicio de StockX para tests
class MockStockXService extends StockXService {
final List<Product> mockProducts;
final String? mockError;
final Duration delay;

MockStockXService({
this.mockProducts = const [],
this.mockError,
this.delay = const Duration(milliseconds: 50),
}) : super(apiKey: 'test-api-key');

@override
Future<ProductResponse> fetchProducts({int limit = 20}) async {
await Future.delayed(delay);
if (mockError != null) throw Exception(mockError);
return ProductResponse(products: mockProducts);
}

@override
Future<ProductResponse> searchProducts(String query, {int limit = 20}) async {
await Future.delayed(delay);
if (mockError != null) throw Exception(mockError);
final filtered = mockProducts
.where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
.toList();
return ProductResponse(products: filtered);
}
}

void main() {
// Productos de prueba con todos los campos requeridos
final testProducts = [
Product(
id: '1',
name: 'Nike Air Jordan 1',
imageUrl: '[https://via.placeholder.com/400](https://via.placeholder.com/400)',
price: 150.0,
brand: 'Nike',
color: 'Red/Black', // campo obligatorio según tu modelo
size: '9',           // campo obligatorio según tu modelo
),
Product(
id: '2',
name: 'Adidas Yeezy Boost',
imageUrl: '[https://via.placeholder.com/400](https://via.placeholder.com/400)',
price: 220.0,
brand: 'Adidas',
color: 'White/Grey',
size: '10',
),
];

group('HomeScreen Widget Tests', () {
testWidgets('Shows loading indicator while loading', (tester) async {
final mockService = MockStockXService(mockProducts: testProducts, delay: const Duration(milliseconds: 200));
final provider = ProductsProvider(stockXService: mockService);

```
  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => provider,
      child: MyApp(stockXService: mockService),
    ),
  );

  await tester.pump();
  expect(find.text('StockX'), findsOneWidget);
  expect(find.byType(CircularProgressIndicator), findsOneWidget);

  await tester.pumpAndSettle();
  expect(find.byType(CircularProgressIndicator), findsNothing);
  expect(find.text('2 productos'), findsOneWidget);
});

testWidgets('Displays products when loaded', (tester) async {
  final mockService = MockStockXService(mockProducts: testProducts);
  final provider = ProductsProvider(stockXService: mockService);

  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => provider,
      child: MyApp(stockXService: mockService),
    ),
  );

  await tester.pumpAndSettle();
  expect(find.textContaining('Nike Air Jordan'), findsWidgets);
  expect(find.textContaining('Adidas Yeezy'), findsWidgets);
  expect(find.text('2 productos'), findsOneWidget);
});

testWidgets('Shows empty state when no products', (tester) async {
  final mockService = MockStockXService(mockProducts: []);
  final provider = ProductsProvider(stockXService: mockService);

  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => provider,
      child: MyApp(stockXService: mockService),
    ),
  );

  await tester.pumpAndSettle();
  expect(find.text('No hay productos disponibles'), findsOneWidget);
  expect(find.byIcon(Icons.inventory_2_outlined), findsOneWidget);
});

testWidgets('Search filters products', (tester) async {
  final mockService = MockStockXService(mockProducts: testProducts);
  final provider = ProductsProvider(stockXService: mockService);

  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => provider,
      child: MyApp(stockXService: mockService),
    ),
  );

  await tester.pumpAndSettle();
  expect(provider.filteredProducts.length, 2);

  final searchField = find.byType(TextField);
  await tester.enterText(searchField, 'Nike');
  await tester.pump();
  expect(provider.filteredProducts.length, 1);
  expect(provider.filteredProducts.first.name, contains('Nike'));

  await tester.enterText(searchField, '');
  await tester.pump();
  expect(provider.filteredProducts.length, 2);
});

testWidgets('Error state shows retry button', (tester) async {
  final mockService = MockStockXService(mockProducts: [], mockError: 'Error de conexión');
  final provider = ProductsProvider(stockXService: mockService);

  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => provider,
      child: MyApp(stockXService: mockService),
    ),
  );

  await tester.pumpAndSettle();
  expect(find.textContaining('Error'), findsOneWidget);
  expect(find.text('Reintentar'), findsOneWidget);
  expect(find.byIcon(Icons.error_outline), findsOneWidget);
});
```

});

group('ProductsProvider Unit Tests', () {
test('loadProducts sets products correctly', () async {
final mockService = MockStockXService(mockProducts: testProducts);
final provider = ProductsProvider(stockXService: mockService);

```
  await provider.loadProducts();
  expect(provider.products.length, 2);
  expect(provider.filteredProducts.length, 2);
  expect(provider.errorMessage, isNull);
});

test('loadProducts handles errors', () async {
  final mockService = MockStockXService(mockProducts: [], mockError: 'Network error');
  final provider = ProductsProvider(stockXService: mockService);

  await provider.loadProducts();
  expect(provider.products, isEmpty);
  expect(provider.errorMessage, isNotNull);
});

test('searchProducts filters correctly', () async {
  final mockService = MockStockXService(mockProducts: testProducts);
  final provider = ProductsProvider(stockXService: mockService);
  await provider.loadProducts();

  provider.searchProducts('Nike');
  expect(provider.filteredProducts.length, 1);
  expect(provider.filteredProducts.first.name, contains('Nike'));

  provider.searchProducts('');
  expect(provider.filteredProducts.length, 2);
});

test('sortByPrice sorts correctly', () async {
  final mockService = MockStockXService(mockProducts: testProducts);
  final provider = ProductsProvider(stockXService: mockService);
  await provider.loadProducts();

  provider.sortByPrice(ascending: true);
  expect(provider.filteredProducts.first.price, 150.0);
  provider.sortByPrice(ascending: false);
  expect(provider.filteredProducts.first.price, 220.0);
});
```

});
}
