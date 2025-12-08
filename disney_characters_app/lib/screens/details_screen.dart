import 'package:flutter/material.dart';
import 'package:disney_characters_app/models/character.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final character = ModalRoute.of(context)!.settings.arguments as Character;

    return Scaffold(
      appBar: AppBar(title: Text(character.name)),
      body: Center(
        child: Image.network(
          character.imageUrl.isNotEmpty
              ? character.imageUrl
              : 'https://via.placeholder.com/400x400?text=No+Image',
          errorBuilder: (_, __, ___) =>
              Container(color: Colors.grey, child: const Icon(Icons.broken_image, size: 50)),
        ),
      ),
    );
  }
}
