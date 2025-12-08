import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/characters_provider.dart';
import '../widgets/character_card_swiper.dart';
import '../widgets/character_slider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CharactersProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Disney Characters"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: provider.isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: Colors.deepPurple,
              ),
            )
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Card Swiper - Personatges destacats
                  const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      'Personatges Destacats',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                  CharacterCardSwiper(
                    characters: provider.characters.take(10).toList(),
                  ),

                  const SizedBox(height: 20),

                  // Slider - Tots els personatges
                  const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      'Tots els Personatges',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                  CharacterSlider(characters: provider.characters),

                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }
}
