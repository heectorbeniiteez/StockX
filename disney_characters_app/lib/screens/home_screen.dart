import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:disney_characters_app/providers/characters_provider.dart';
import 'package:disney_characters_app/widgets/card_swiper.dart';
import 'package:disney_characters_app/widgets/character_slider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CharactersProvider>(context);

    if (provider.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Disney Characters")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CardSwiper(characters: provider.characters),
            CharacterSlider(characters: provider.characters),
          ],
        ),
      ),
    );
  }
}
