import '../../../models/character_model.dart';

class FavoriteState {
  final List<CharacterModel> favoriteCharacters;
  final Set<int> favoriteCharacterIds;

  FavoriteState({
    required this.favoriteCharacters,
    required this.favoriteCharacterIds,
  });

  FavoriteState copyWith({
    List<CharacterModel>? favoriteCharacters,
    Set<int>? favoriteCharacterIds,
  }) {
    return FavoriteState(
      favoriteCharacters: favoriteCharacters ?? this.favoriteCharacters,
      favoriteCharacterIds: favoriteCharacterIds ?? this.favoriteCharacterIds,
    );
  }
}