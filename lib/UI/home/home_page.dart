import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:in_and_out_20_min_adventure/DI/di.dart';
import 'package:provider/provider.dart';

import '../../app/loading_state.dart';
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
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: ChangeNotifierProvider<HomePageVM>(
        create: (_) => getIt.get<HomePageVM>(),
        child: Consumer<HomePageVM>(
          builder: (_, vm, _) {
            if (vm.state.loadingState == LoadingState.loading) {
              return const Center(child: CircularProgressIndicator());
            } else if (vm.state.loadingState == LoadingState.error) {
              return const Center(child: Text('An error occurred'));
            } else if (vm.state.data != null) {
              return MasonryGridView.builder(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 20),
                gridDelegate:
                    const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                itemCount: vm.state.data!.length,
                itemBuilder: (context, index) {
                  final item = vm.state.data![index];
                  return CharacterCard(key: ValueKey(item.id), character: item);
                },
              );
            } else {
              return const Center(child: Text('No data available'));
            }
          },
        ),
      ),
    );
  }
}
