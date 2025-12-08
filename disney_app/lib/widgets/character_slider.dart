import 'package:flutter/material.dart';
import 'package:disney_app/models/character.dart';

class CharacterSlider extends StatelessWidget {
final List<Character> characters;

const CharacterSlider({super.key, required this.characters});

@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.symmetric(horizontal: 10),
child: GridView.builder(
shrinkWrap: true,
physics: const NeverScrollableScrollPhysics(),
itemCount: characters.length,
gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
crossAxisCount: 2,
childAspectRatio: 0.7,
crossAxisSpacing: 10,
mainAxisSpacing: 10,
),
itemBuilder: (*, index) {
final character = characters[index];
return GestureDetector(
onTap: () => Navigator.pushNamed(
context,
'details',
arguments: character,
),
child: Card(
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
child: Column(
children: [
Expanded(
flex: 3,
child: Hero(
tag: character.id.toString(),
child: ClipRRect(
borderRadius: const BorderRadius.only(
topLeft: Radius.circular(15),
topRight: Radius.circular(15),
),
child: Image.network(
character.imageUrl ?? '[https://via.placeholder.com/400x400](https://via.placeholder.com/400x400)',
fit: BoxFit.cover,
errorBuilder: (*, __, ___) => Container(color: Colors.grey),
),
),
),
),
Expanded(
flex: 1,
child: Center(
child: Text(
character.name,
maxLines: 2,
overflow: TextOverflow.ellipsis,
style: const TextStyle(fontWeight: FontWeight.bold),
),
),
),
],
),
),
);
},
),
);
}
}
