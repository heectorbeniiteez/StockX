import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movies_app/providers/products_provider.dart';
import 'package:movies_app/services/stockx_auth_service.dart';
import 'package:movies_app/widgets/card_swiper.dart';
import 'package:movies_app/widgets/product_slider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final provider = Provider.of<ProductsProvider>(context, listen: false);
      if (provider.products.isEmpty && !provider.isLoading) {
        provider.loadProducts();
      }
    });
  }

  Future<void> _handleLogout() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text('¿Estás seguro que deseas cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );

    if (shouldLogout == true && mounted) {
      final authService = context.read<StockXAuthService>();
      await authService.logout();
      
      if (mounted) {
        Navigator.pushReplacementNamed(context, 'login');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'StockX',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          if (!productsProvider.isLoading && productsProvider.products.isNotEmpty)
            PopupMenuButton<String>(
              icon: const Icon(Icons.sort, color: Colors.white),
              onSelected: (value) {
                if (value == 'asc') {
                  productsProvider.sortByPrice(ascending: true);
                } else if (value == 'desc') {
                  productsProvider.sortByPrice(ascending: false);
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'asc',
                  child: Text('Precio: Menor a Mayor'),
                ),
                const PopupMenuItem(
                  value: 'desc',
                  child: Text('Precio: Mayor a Menor'),
                ),
              ],
            ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: _handleLogout,
            tooltip: 'Cerrar sesión',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => productsProvider.refreshProducts(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              // Barra de búsqueda
              if (!productsProvider.isLoading)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    onChanged: productsProvider.searchProducts,
                    decoration: InputDecoration(
                      hintText: 'Buscar productos...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),

              // Estado de carga
              if (productsProvider.isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(50.0),
                    child: CircularProgressIndicator(),
                  ),
                ),

              // Estado de error
              if (productsProvider.errorMessage != null)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 60,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          productsProvider.errorMessage!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          onPressed: () => productsProvider.loadProducts(),
                          icon: const Icon(Icons.refresh),
                          label: const Text('Reintentar'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Estado vacío
              if (!productsProvider.isLoading &&
                  productsProvider.errorMessage == null &&
                  productsProvider.filteredProducts.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(50.0),
                    child: Column(
                      children: [
                        Icon(Icons.inventory_2, size: 60, color: Colors.grey),
                        SizedBox(height: 20),
                        Text(
                          'No hay productos disponibles',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),

              // Productos cargados
              if (!productsProvider.isLoading &&
                  productsProvider.errorMessage == null &&
                  productsProvider.filteredProducts.isNotEmpty) ...[
                CardSwiper(products: productsProvider.filteredProducts),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Todos los productos',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${productsProvider.filteredProducts.length} productos',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                ProductSlider(products: productsProvider.filteredProducts),

                const SizedBox(height: 20),
              ],
            ],
          ),
        ),
      ),
    );
  }
}