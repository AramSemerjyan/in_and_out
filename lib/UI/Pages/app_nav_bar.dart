import 'package:flutter/material.dart';
import 'package:in_and_out_20_min_adventure/DI/di.dart';
import 'package:in_and_out_20_min_adventure/l10n/generated/app_localizations.dart';
import 'package:in_and_out_20_min_adventure/utils/app_colors.dart';
import 'package:provider/provider.dart';

import 'favorite/favorite_page.dart';
import 'favorite/favorite_vm.dart';
import 'home/home_page.dart';
import 'home/home_page_vm.dart';
import 'settings/settings_page.dart';

class AppNavBar extends StatefulWidget {
  const AppNavBar({super.key});

  @override
  State<AppNavBar> createState() => _AppNavBarState();
}

class _AppNavBarState extends State<AppNavBar> {
  int _selectedIndex = 1;
  static final List<Widget> _pages = <Widget>[
    FavoritePage(),
    HomePage(),
    SettingsPage(),
  ];

  void _onItemTapped(int index) {
    if (index == _selectedIndex) {
      return;
    }

    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => getIt.get<FavoriteVM>()),
          ChangeNotifierProvider(create: (_) => getIt.get<HomePageVM>()),
        ],
        child: IndexedStack(index: _selectedIndex, children: _pages),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: AppColors.grey,
        unselectedItemColor: AppColors.grey,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.favorite),
            label: l10n.navFavorite,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: l10n.navHome,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: l10n.navSettings,
          ),
        ],
      ),
    );
  }
}
