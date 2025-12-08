import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:disney_app/lib/providers/characters_provider.dart';
import 'package:disney_app/lib/services/disney_service.dart';
import 'package:disney_app/lib/screens/home_screen.dart';
import 'package:disney_app/lib/screens/details_screen.dart';

void main() {
runApp(const DisneyApp());
}

class DisneyApp extends StatelessWidget {
const DisneyApp({super.key});

@override
Widget build(BuildContext context) {
return MultiProvider(
providers: [
Provider<DisneyService>(create: (*) => DisneyService()),
ChangeNotifierProxyProvider<DisneyService, CharactersProvider>(
create: (*) => CharactersProvider(disneyService: *.read<DisneyService>()),
update: (*, service, provider) => provider!..updateService(service),
),
],
child: MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Disney Characters',
initialRoute: '/',
routes: {
'/': (*) => const HomeScreen(),
'details': (*) => const DetailsScreen(),
},
theme: ThemeData(
primarySwatch: Colors.blue,
appBarTheme: const AppBarTheme(backgroundColor: Colors.black),
scaffoldBackgroundColor: Colors.grey[100],
),
),
);
}
}
