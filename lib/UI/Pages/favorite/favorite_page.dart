import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../home/widgets/characters_list_view.dart';
import '../../common/empty_data_view.dart';
import '../../../app/loading_state.dart';
import '../../common/error_view.dart';
import '../../common/loader_view.dart';
import 'favorite_state.dart';
import 'favorite_vm.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        actions: [
          PopupMenuButton<FavoriteSortBy>(
            initialValue:
                context.read<FavoriteVM>().state.data?.sortBy ??
                FavoriteSortBy.name,
            tooltip: 'Sort by',
            onSelected: (value) {
              context.read<FavoriteVM>().setSortBy(value);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: FavoriteSortBy.name,
                child: Text('Sort by name'),
              ),
              PopupMenuItem(
                value: FavoriteSortBy.status,
                child: Text('Sort by status'),
              ),
            ],
          ),
          Consumer<FavoriteVM>(
            builder: (_, vm, _) {
              final isAscending = vm.state.data?.isAscending ?? true;
              return IconButton(
                tooltip: isAscending ? 'Ascending' : 'Descending',
                onPressed: vm.toggleSortOrder,
                icon: Icon(
                  isAscending
                      ? Icons.arrow_upward_rounded
                      : Icons.arrow_downward_rounded,
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<FavoriteVM>(
        builder: (_, vm, _) {
          if (vm.state.loadingState == LoadingState.loading) {
            return const LoaderView();
          } else if (vm.state.loadingState == LoadingState.error) {
            return const ErrorView();
          } else if (vm.state.data != null) {
            if (vm.state.data!.favoriteCharacters.isEmpty) {
              return const EmptyDataView();
            }
            return CharactersListView(
              characters: vm.state.data!.favoriteCharacters,
            );
          } else {
            return const EmptyDataView();
          }
        },
      ),
    );
  }
}
