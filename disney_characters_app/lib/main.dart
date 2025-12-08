import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:disney_characters_app/providers/characters_provider.dart';
import 'package:disney_characters_app/screens/home_screen.dart';
import 'package:disney_characters_app/screens/details_screen.dart';

void main() {
  runApp(const DisneyApp());
}

class DisneyApp extends StatelessWidget {
  const DisneyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CharactersProvider())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Disney Characters App',
        initialRoute: 'home',
        routes: {
          'home': (_) => const HomeScreen(),
          'details': (_) => const DetailsScreen(),
        },
      ),
    );
  }
}
