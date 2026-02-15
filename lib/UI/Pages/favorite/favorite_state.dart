import '../../../models/character_model.dart';

enum FavoriteSortBy { name, status }

class FavoriteState {
  final List<CharacterModel> favoriteCharacters;
  final Set<int> favoriteCharacterIds;
  final FavoriteSortBy sortBy;
  final bool isAscending;

  FavoriteState({
    required this.favoriteCharacters,
    required this.favoriteCharacterIds,
    this.sortBy = FavoriteSortBy.name,
    this.isAscending = true,
  });

  FavoriteState copyWith({
    List<CharacterModel>? favoriteCharacters,
    Set<int>? favoriteCharacterIds,
    FavoriteSortBy? sortBy,
    bool? isAscending,
  }) {
    return FavoriteState(
      favoriteCharacters: favoriteCharacters ?? this.favoriteCharacters,
      favoriteCharacterIds: favoriteCharacterIds ?? this.favoriteCharacterIds,
      sortBy: sortBy ?? this.sortBy,
      isAscending: isAscending ?? this.isAscending,
    );
  }
}
