import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:disney_app/models/character.dart';

class CardSwiper extends StatelessWidget {
final List<Character> characters;

const CardSwiper({super.key, required this.characters});

@override
Widget build(BuildContext context) {
if (characters.isEmpty) return const SizedBox.shrink();
final size = MediaQuery.of(context).size;
final swiperCharacters = characters.take(10).toList();

```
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
          tag: character.id.toString(),
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    character.imageUrl ?? 'https://via.placeholder.com/400x400',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: Colors.grey),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      color: Colors.black54,
                      child: Text(
                        character.name,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  ),
);
```

}
}
