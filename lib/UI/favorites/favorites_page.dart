import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';

import 'favorites_page_vm.dart';
import '../home/widgets/character_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: Consumer<FavoritesPageVM>(
        builder: (_, vm, _) {
          final favorites = vm.favorites;
          if (favorites.isEmpty) {
            return const Center(
              child: Text('No favorite cards yet. Add some from Home page.'),
            );
          }

          return MasonryGridView.builder(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 20),
            gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final item = favorites[index];
              return CharacterCard(
                character: item,
                isFavorite: vm.isFavorite(item),
                onFavoritePressed: () => vm.toggleFavorite(item),
              );
            },
          );
        },
      ),
    );
  }
}
