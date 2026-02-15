import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:in_and_out_20_min_adventure/UI/common/empty_data_view.dart';
import 'package:provider/provider.dart';

import '../../../DI/di.dart';
import '../../../app/loading_state.dart';
import '../../../models/character_model.dart';
import '../../common/error_view.dart';
import '../../common/loader_view.dart';
import '../home/widgets/character_card.dart';
import 'favorite_vm.dart';

class FavoritePage extends StatefulWidget {
  static Widget build() {
    return ChangeNotifierProvider<FavoriteVM>(
      create: (_) => getIt.get<FavoriteVM>(),
      child: FavoritePage(),
    );
  }

  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FavoriteVM>().getFavoriteCharacters();
    });
  }

  Widget _buildContent(List<CharacterModel> characters) {
    return MasonryGridView.builder(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 20),
      gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      itemCount: characters.length,
      itemBuilder: (context, index) {
        final item = characters[index];
        return Consumer<FavoriteVM>(
          builder: (context, favoriteVM, _) {
            final isFavorite =
                favoriteVM.state.data?.favoriteCharacterIds.contains(item.id) ??
                false;
            return CharacterCard(
              key: ValueKey(item.id),
              character: item,
              isFavorite: isFavorite,
              onFavoriteToggle: () {
                if (isFavorite) {
                  favoriteVM.removeFavoriteCharacterId(item.id);
                } else {
                  favoriteVM.addFavoriteCharacterId(item.id);
                }
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: Consumer<FavoriteVM>(
        builder: (_, vm, _) {
          if (vm.state.loadingState == LoadingState.loading) {
            return const LoaderView();
          } else if (vm.state.loadingState == LoadingState.error) {
            return const ErrorView();
          } else if (vm.state.data != null) {
            return _buildContent(vm.state.data?.favoriteCharacters ?? []);
          } else {
            return const EmptyDataView();
          }
        },
      ),
    );
  }
}
