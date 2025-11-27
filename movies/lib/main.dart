import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movies_app/providers/products_provider.dart';
import 'package:movies_app/services/stockx_auth_service.dart';
import 'package:movies_app/services/stockx_service.dart';
import 'package:movies_app/screens/auth_check_screen.dart';
import 'package:movies_app/screens/login_screen.dart';
import 'package:movies_app/screens/home_screen.dart';
import 'package:movies_app/screens/details_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Servicio de autenticación OAuth2
        Provider<StockXAuthService>(
          create: (_) => StockXAuthService(),
        ),
        
        // Servicio de API que depende del auth service
        ProxyProvider<StockXAuthService, StockXService>(
          update: (_, authService, __) => StockXService(
            authService: authService,
            apiKey: 'LIESmaBOFW7B42vewdQUt2CVS2mw88tz8lBuccJQ',
          ),
        ),
        
        // Provider de productos que depende del servicio
        ProxyProvider<StockXService, ProductsProvider>(
          update: (_, stockXService, __) => ProductsProvider(
            stockXService: stockXService,
          ),
        ),
      ],
      child: MaterialApp(
        title: 'StockX App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.green,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.black,
            elevation: 0,
          ),
          scaffoldBackgroundColor: Colors.grey[100],
        ),
        initialRoute: 'auth_check',
        routes: {
          'auth_check': (context) => const AuthCheckScreen(),
          'login': (context) => const LoginScreen(),
          'home': (context) => const HomeScreen(),
          'details': (context) => const DetailsScreen(),
        },
      ),
    );
  }
}