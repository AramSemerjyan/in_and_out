import 'package:in_and_out_20_min_adventure/services/repo/characters_repo.dart';
import 'package:injectable/injectable.dart';

import '../../../app/app_notifier.dart';
import 'favorite_state.dart';

abstract class FavoriteVM extends AppNotifier<FavoriteState> {
  Future<void> getFavoriteCharacters();
  Future<void> addFavoriteCharacterId(int id);
  Future<void> removeFavoriteCharacterId(int id);
}

@Injectable(as: FavoriteVM)
class FavoriteVMImpl extends FavoriteVM {
  final CharactersRepo _charactersRepo;

  FavoriteVMImpl(this._charactersRepo) {
    _init();
  }

  void _init() async {
    successState(
      FavoriteState(
        favoriteCharacters: [],
        favoriteCharacterIds: await _charactersRepo.getFavoriteCharacterIds(),
      ),
    );
  }

  @override
  Future<void> addFavoriteCharacterId(int id) async {
    await _charactersRepo.saveFavoriteCharacterId(id);
    final updatedIds = Set<int>.from(state.data?.favoriteCharacterIds ?? {})
      ..add(id);
    successState(
      state.data?.copyWith(
        favoriteCharacterIds: updatedIds,
        favoriteCharacters:
            state.data?.favoriteCharacters
                .where((character) => updatedIds.contains(character.id))
                .toList() ??
            [],
      ),
    );
  }

  @override
  Future<void> removeFavoriteCharacterId(int id) async {
    await _charactersRepo.removeFavoriteCharacterId(id);
    final updatedIds = Set<int>.from(state.data?.favoriteCharacterIds ?? {})
      ..remove(id);
    successState(
      state.data?.copyWith(
        favoriteCharacterIds: updatedIds,
        favoriteCharacters:
            state.data?.favoriteCharacters
                .where((character) => updatedIds.contains(character.id))
                .toList() ??
            [],
      ),
    );
  }

  @override
  Future<void> getFavoriteCharacters() async {
    try {
      loadingState();
      final favoriteCharacters = await _charactersRepo.getFavoriteCharacters();
      successState(
        state.data?.copyWith(favoriteCharacters: favoriteCharacters),
      );
    } catch (e) {
      errorState(e.toString());
    }
  }
}
