import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../models/character_model.dart';

abstract class FavoritesPageVM extends ChangeNotifier {
  List<CharacterModel> get favorites;
  bool isFavorite(CharacterModel character);
  void toggleFavorite(CharacterModel character);
}

@Injectable(as: FavoritesPageVM)
class FavoritesPageVMImpl extends FavoritesPageVM {
  final List<CharacterModel> _favorites = <CharacterModel>[];
  final Set<int> _favoriteIds = <int>{};

  @override
  List<CharacterModel> get favorites =>
      List<CharacterModel>.unmodifiable(_favorites);

  @override
  bool isFavorite(CharacterModel character) =>
      _favoriteIds.contains(character.id);

  @override
  void toggleFavorite(CharacterModel character) {
    if (_favoriteIds.contains(character.id)) {
      _favoriteIds.remove(character.id);
      _favorites.removeWhere((CharacterModel item) => item.id == character.id);
      notifyListeners();
      return;
    }

    _favoriteIds.add(character.id);
    _favorites.add(character);
    notifyListeners();
  }
}
