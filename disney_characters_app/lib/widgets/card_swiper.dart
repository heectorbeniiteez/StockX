import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:disney_characters_app/models/character.dart';

class CardSwiper extends StatelessWidget {
  final List<Character> characters;

  const CardSwiper({super.key, required this.characters});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final swiperCharacters = characters.take(10).toList();

    if (swiperCharacters.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      width: double.infinity,
      height: size.height * 0.5,
      child: Swiper(
        itemCount: swiperCharacters.length,
        layout: SwiperLayout.STACK,
        itemWidth: size.width * 0.65,
        itemHeight: size.height * 0.45,
        itemBuilder: (_, index) {
          final character = swiperCharacters[index];
          return GestureDetector(
            onTap: () => Navigator.pushNamed(
              context,
              'details',
              arguments: character,
            ),
            child: Hero(
              tag: '${character.id}_$index', // único
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    character.imageUrl.isNotEmpty
                        ? character.imageUrl
                        : 'https://via.placeholder.com/400x400?text=No+Image',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: Colors.grey, child: const Icon(Icons.broken_image, size: 50)),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
