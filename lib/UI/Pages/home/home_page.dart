import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:in_and_out_20_min_adventure/DI/di.dart';
import 'package:provider/provider.dart';

import '../../../app/loading_state.dart';
import '../../../models/character_model.dart';
import 'home_page_vm.dart';
import 'widgets/character_card.dart';
import 'widgets/theme_switcher.dart';

class HomePage extends StatefulWidget {
  static Widget build() {
    return ChangeNotifierProvider<HomePageVM>(
      create: (_) => getIt.get<HomePageVM>(),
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

  Widget _buildLoader() {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildError() {
    return const Center(child: Text('An error occurred'));
  }

  Widget _buildEmpty() {
    return const Center(child: Text('No data available'));
  }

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
          return CharacterCard(key: ValueKey(item.id), character: item);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: const [ThemeSwitcher()],
      ),
      body: Consumer<HomePageVM>(
        builder: (_, vm, _) {
          if (vm.state.loadingState == LoadingState.loading) {
            return _buildLoader();
          } else if (vm.state.loadingState == LoadingState.error) {
            return _buildError();
          } else if (vm.state.data != null) {
            return _buildContent(vm.state.data ?? []);
          } else {
            return _buildEmpty();
          }
        },
      ),
    );
  }
}
