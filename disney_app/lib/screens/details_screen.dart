import 'package:flutter/material.dart';
import 'package:disney_app/models/character.dart';

class DetailsScreen extends StatelessWidget {
const DetailsScreen({super.key});

@override
Widget build(BuildContext context) {
final route = ModalRoute.of(context);

```
if (route == null || route.settings.arguments == null) {
  return Scaffold(
    appBar: AppBar(title: const Text('Detalles')),
    body: const Center(child: Text('No se encontró información del personaje')),
  );
}

final args = route.settings.arguments;
if (args is! Character) {
  return Scaffold(
    appBar: AppBar(title: const Text('Detalles')),
    body: const Center(child: Text('Tipo de argumento incorrecto')),
  );
}

final character = args;

return Scaffold(
  appBar: AppBar(title: Text(character.name)),
  body: SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Hero(
          tag: character.id.toString(),
          child: Image.network(
            character.imageUrl ?? 'https://via.placeholder.com/400x400',
            fit: BoxFit.cover,
            width: double.infinity,
            height: 300,
            errorBuilder: (_, __, ___) => Container(
              color: Colors.grey[300],
              width: double.infinity,
              height: 300,
              child: const Icon(Icons.broken_image, size: 100),
            ),
          ),
        ),
        const SizedBox(height: 20),
        _buildInfoSection('Films', character.films),
        _buildInfoSection('TV Shows', character.tvShows),
        _buildInfoSection('Video Games', character.videoGames),
        const SizedBox(height: 20),
      ],
    ),
  ),
);
```

}

Widget _buildInfoSection(String title, List<String> items) {
return Padding(
padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
const SizedBox(height: 5),
if (items.isEmpty)
const Text('Sin información disponible'),
...items.map((item) => Text('• $item')),
],
),
);
}
}
