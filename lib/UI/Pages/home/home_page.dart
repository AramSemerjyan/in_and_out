import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:in_and_out_20_min_adventure/DI/di.dart';
import 'package:provider/provider.dart';

import '../../../app/loading_state.dart';
import '../../../models/character_model.dart';
import '../../common/empty_data_view.dart';
import '../../common/error_view.dart';
import '../../common/loader_view.dart';
import '../favorite/favorite_vm.dart';
import 'home_page_vm.dart';
import 'widgets/character_card.dart';
import 'widgets/theme_switcher.dart';

class HomePage extends StatefulWidget {
  static Widget build() {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<HomePageVM>(
          create: (_) => getIt.get<HomePageVM>(),
        ),
        ChangeNotifierProvider(create: (_) => getIt.get<FavoriteVM>())
      ],
      child: HomePage(),
    );
  }

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        !_isLoadingMore) {
      _isLoadingMore = true;
      await context.read<HomePageVM>().loadMoreCharacters();
      _isLoadingMore = false;
    }
  }

  Widget _buildContent(List<CharacterModel> characters) {
    return RefreshIndicator(
      onRefresh: () async {
        await context.read<HomePageVM>().refreshCharacters();
      },
      child: MasonryGridView.builder(
        controller: _scrollController,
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
              final isFavorite = favoriteVM.state.data?.favoriteCharacterIds.contains(item.id) ?? false;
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Consumer<HomePageVM>(
        builder: (_, vm, _) {
          if (vm.state.loadingState == LoadingState.loading) {
            return const LoaderView();
          } else if (vm.state.loadingState == LoadingState.error) {
            return ErrorView(onRetry: () => context.read<HomePageVM>().refreshCharacters(),);
          } else if (vm.state.data != null) {
            return _buildContent(vm.state.data ?? []);
          } else {
            return EmptyDataView(onRetry: () => context.read<HomePageVM>().refreshCharacters(),);
          }
        },
      ),
    );
  }
}
