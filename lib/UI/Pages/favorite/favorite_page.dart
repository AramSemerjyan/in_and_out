import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../home/widgets/characters_list_view.dart';
import '../../common/empty_data_view.dart';
import '../../../DI/di.dart';
import '../../../app/loading_state.dart';
import '../../common/error_view.dart';
import '../../common/loader_view.dart';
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
            return CharactersListView(characters: vm.state.data?.favoriteCharacters ?? []);
          } else {
            return const EmptyDataView();
          }
        },
      ),
    );
  }
}
