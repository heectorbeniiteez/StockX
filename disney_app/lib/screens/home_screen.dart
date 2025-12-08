import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:disney_app/providers/characters_provider.dart';
import 'package:disney_app/widgets/card_swiper.dart';
import 'package:disney_app/widgets/character_slider.dart';

class HomeScreen extends StatefulWidget {
const HomeScreen({super.key});

@override
State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
@override
void initState() {
super.initState();
Future.microtask(() {
final provider = Provider.of<CharactersProvider>(context, listen: false);
if (provider.characters.isEmpty && !provider.isLoading) {
provider.loadCharacters();
}
});
}

@override
Widget build(BuildContext context) {
final provider = Provider.of<CharactersProvider>(context);

```
return Scaffold(
  appBar: AppBar(title: const Text('Disney Characters')),
  body: RefreshIndicator(
    onRefresh: provider.loadCharacters,
    child: SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
          if (!provider.isLoading)
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                onChanged: provider.searchCharacters,
                decoration: InputDecoration(
                  hintText: 'Buscar personajes...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
            ),
          if (provider.isLoading)
            const Padding(
              padding: EdgeInsets.all(50),
              child: Center(child: CircularProgressIndicator()),
            ),
          if (provider.errorMessage != null)
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(provider.errorMessage!),
            ),
          if (!provider.isLoading &&
              provider.errorMessage == null &&
              provider.filteredCharacters.isNotEmpty) ...[
            CardSwiper(characters: provider.filteredCharacters),
            const SizedBox(height: 20),
            CharacterSlider(characters: provider.filteredCharacters),
          ],
        ],
      ),
    ),
  ),
);
```

}
}
