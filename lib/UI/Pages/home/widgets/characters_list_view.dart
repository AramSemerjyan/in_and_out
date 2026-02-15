import 'package:flutter/material.dart';
import 'package:in_and_out_20_min_adventure/models/character_model.dart';
import 'package:provider/provider.dart';

import '../../favorite/favorite_vm.dart';
import 'character_card.dart';

class CharactersListView extends StatefulWidget {
  final List<CharacterModel> characters;
  final Future<void> Function()? onRefresh;
  final Future<void> Function()? onLoadMore;

  const CharactersListView({
    super.key,
    this.characters = const [],
    this.onRefresh,
    this.onLoadMore,
  });

  @override
  State<CharactersListView> createState() => _CharactersListViewState();
}

class _CharactersListViewState extends State<CharactersListView> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() async {
    if (widget.onLoadMore != null) {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          !_isLoadingMore) {
        _isLoadingMore = true;
        await widget.onLoadMore!();
        _isLoadingMore = false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        if (widget.onRefresh != null) {
          await widget.onRefresh!();
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: ListView.separated(
          controller: _scrollController,
          itemCount: widget.characters.length,
          separatorBuilder: (context, index) => const SizedBox(height: 8.0),
          itemBuilder: (context, index) {
            final item = widget.characters[index];
            return Consumer<FavoriteVM>(
              builder: (context, favoriteVM, _) {
                final isFavorite =
                    favoriteVM.state.data?.favoriteCharacterIds.contains(
                      item.id,
                    ) ??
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
        ),
      ),
    );
  }
}
