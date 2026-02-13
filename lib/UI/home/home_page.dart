import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:in_and_out_20_min_adventure/DI/di.dart';
import 'package:provider/provider.dart';

import '../../app/loading_state.dart';
import '../favorites/favorites_page.dart';
import '../favorites/favorites_page_vm.dart';
import 'home_page_vm.dart';
import 'widgets/character_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: <ChangeNotifierProvider<dynamic>>[
        ChangeNotifierProvider<HomePageVM>(
          create: (_) => getIt.get<HomePageVM>(),
        ),
        ChangeNotifierProvider<FavoritesPageVM>(
          create: (_) => FavoritesPageVMImpl(),
        ),
      ],
      child: Consumer2<HomePageVM, FavoritesPageVM>(
        builder: (context, homeVm, favoritesVm, _) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Home'),
              actions: <Widget>[
                IconButton(
                  tooltip: 'Favorites',
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            ChangeNotifierProvider<FavoritesPageVM>.value(
                              value: favoritesVm,
                              child: const FavoritesPage(),
                            ),
                      ),
                    );
                  },
                  icon: Stack(
                    clipBehavior: Clip.none,
                    children: <Widget>[
                      const Icon(Icons.favorite_border),
                      if (favoritesVm.favorites.isNotEmpty)
                        Positioned(
                          right: -5,
                          top: -5,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              favoritesVm.favorites.length.toString(),
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onPrimary,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            body: _buildBody(homeVm, favoritesVm),
          );
        },
      ),
    );
  }

  Widget _buildBody(HomePageVM homeVm, FavoritesPageVM favoritesVm) {
    if (homeVm.state.loadingState == LoadingState.loading) {
      return const Center(child: CircularProgressIndicator());
    } else if (homeVm.state.loadingState == LoadingState.error) {
      return const Center(child: Text('An error occurred'));
    } else if (homeVm.state.data != null) {
      return MasonryGridView.builder(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 20),
        gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        itemCount: homeVm.state.data!.length,
        itemBuilder: (context, index) {
          final item = homeVm.state.data![index];
          return CharacterCard(
            character: item,
            isFavorite: favoritesVm.isFavorite(item),
            onFavoritePressed: () => favoritesVm.toggleFavorite(item),
          );
        },
      );
    } else {
      return const Center(child: Text('No data available'));
    }
  }
}
