import 'package:injectable/injectable.dart';

import '../../../models/character_model.dart';
import '../../../services/repo/characters_repo.dart';
import '../../../app/app_notifier.dart';
import 'favorite_state.dart';

abstract class FavoriteVM extends AppNotifier<FavoriteState> {
  Future<void> getFavoriteCharacters();
  Future<void> addFavoriteCharacterId(int id);
  Future<void> removeFavoriteCharacterId(int id);
  void setSortBy(FavoriteSortBy sortBy);
  void toggleSortOrder();
}

@Injectable(as: FavoriteVM)
class FavoriteVMImpl extends FavoriteVM {
  final CharactersRepo _charactersRepo;

  FavoriteVMImpl(this._charactersRepo) {
    _init();
  }

  void _init() async {
    try {
      final favoriteCharacters = await _charactersRepo.getFavoriteCharacters();
      final favoriteCharacterIds = await _charactersRepo
          .getFavoriteCharacterIds();
      successState(
        FavoriteState(
          favoriteCharacters: _sortCharacters(
            favoriteCharacters,
            sortBy: FavoriteSortBy.name,
            isAscending: true,
          ),
          favoriteCharacterIds: favoriteCharacterIds,
        ),
      );
    } catch (e) {
      errorState(e.toString());
    }
  }

  @override
  Future<void> addFavoriteCharacterId(int id) async {
    try {
      await _charactersRepo.saveFavoriteCharacterId(id);
      final updatedIds = Set<int>.from(state.data?.favoriteCharacterIds ?? {})
        ..add(id);
      final favoriteCharacters = await _charactersRepo.getFavoriteCharacters();
      final sortBy = state.data?.sortBy ?? FavoriteSortBy.name;
      final isAscending = state.data?.isAscending ?? true;
      successState(
        state.data?.copyWith(
          favoriteCharacterIds: updatedIds,
          favoriteCharacters: _sortCharacters(
            favoriteCharacters,
            sortBy: sortBy,
            isAscending: isAscending,
          ),
        ),
      );
    } catch (e) {
      errorState(e.toString());
    }
  }

  @override
  Future<void> removeFavoriteCharacterId(int id) async {
    try {
      await _charactersRepo.removeFavoriteCharacterId(id);
      final updatedIds = Set<int>.from(state.data?.favoriteCharacterIds ?? {})
        ..remove(id);
      final sortBy = state.data?.sortBy ?? FavoriteSortBy.name;
      final isAscending = state.data?.isAscending ?? true;
      successState(
        state.data?.copyWith(
          favoriteCharacterIds: updatedIds,
          favoriteCharacters: _sortCharacters(
            state.data?.favoriteCharacters
                    .where((character) => updatedIds.contains(character.id))
                    .toList() ??
                [],
            sortBy: sortBy,
            isAscending: isAscending,
          ),
        ),
      );
    } catch (e) {
      errorState(e.toString());
    }
  }

  @override
  Future<void> getFavoriteCharacters() async {
    try {
      loadingState();
      final favoriteCharacters = await _charactersRepo.getFavoriteCharacters();
      final sortBy = state.data?.sortBy ?? FavoriteSortBy.name;
      final isAscending = state.data?.isAscending ?? true;
      successState(
        state.data?.copyWith(
          favoriteCharacters: _sortCharacters(
            favoriteCharacters,
            sortBy: sortBy,
            isAscending: isAscending,
          ),
        ),
      );
    } catch (e) {
      errorState(e.toString());
    }
  }

  @override
  void setSortBy(FavoriteSortBy sortBy) {
    final current = state.data;
    if (current == null || current.sortBy == sortBy) {
      return;
    }

    successState(
      current.copyWith(
        sortBy: sortBy,
        favoriteCharacters: _sortCharacters(
          current.favoriteCharacters,
          sortBy: sortBy,
          isAscending: current.isAscending,
        ),
      ),
    );
  }

  @override
  void toggleSortOrder() {
    final current = state.data;
    if (current == null) {
      return;
    }

    final isAscending = !current.isAscending;
    successState(
      current.copyWith(
        isAscending: isAscending,
        favoriteCharacters: _sortCharacters(
          current.favoriteCharacters,
          sortBy: current.sortBy,
          isAscending: isAscending,
        ),
      ),
    );
  }

  List<CharacterModel> _sortCharacters(
    List<CharacterModel> characters, {
    required FavoriteSortBy sortBy,
    required bool isAscending,
  }) {
    final sorted = List<CharacterModel>.from(characters);
    sorted.sort((a, b) {
      final aValue = (sortBy == FavoriteSortBy.name ? a.name : a.status)
          .trim()
          .toLowerCase();
      final bValue = (sortBy == FavoriteSortBy.name ? b.name : b.status)
          .trim()
          .toLowerCase();

      final valueCompare = aValue.compareTo(bValue);
      if (valueCompare != 0) {
        return isAscending ? valueCompare : -valueCompare;
      }

      return isAscending ? a.id.compareTo(b.id) : b.id.compareTo(a.id);
    });
    return sorted;
  }
}
