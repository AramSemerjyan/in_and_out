import 'package:flutter/material.dart';
import 'package:in_and_out_20_min_adventure/DI/di.dart';
import 'package:in_and_out_20_min_adventure/UI/Pages/home/widgets/characters_list_view.dart';
import 'package:provider/provider.dart';

import '../../../app/loading_state.dart';
import '../../common/empty_data_view.dart';
import '../../common/error_view.dart';
import '../../common/loader_view.dart';
import '../favorite/favorite_vm.dart';
import 'home_page_vm.dart';

class HomePage extends StatefulWidget {
  static Widget build() {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<HomePageVM>(
          create: (_) => getIt.get<HomePageVM>(),
        ),
        ChangeNotifierProvider(create: (_) => getIt.get<FavoriteVM>()),
      ],
      child: HomePage(),
    );
  }

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Consumer<HomePageVM>(
        builder: (_, vm, _) {
          if (vm.state.loadingState == LoadingState.loading) {
            return const LoaderView();
          } else if (vm.state.loadingState == LoadingState.error) {
            return ErrorView(onRetry: () => vm.refreshCharacters());
          } else if (vm.state.data != null) {
            return CharactersListView(
              characters: vm.state.data ?? [],
              onRefresh: () => vm.refreshCharacters(),
              onLoadMore: () => vm.loadMoreCharacters(),
            );
          } else {
            return EmptyDataView(onRetry: () => vm.refreshCharacters());
          }
        },
      ),
    );
  }
}
