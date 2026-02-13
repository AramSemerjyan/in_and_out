import 'package:in_and_out_20_min_adventure/models/character_model.dart';

abstract class CharactersRepo {
  Future<void> saveCharacters({required List<CharacterModel> characters});
  Future<List<CharacterModel>> getCharacters();
}

class CharactersRepoImpl implements CharactersRepo {
  @override
  Future<void> saveCharacters({required List<CharacterModel> characters}) {
    // TODO: implement saveCharacters
    throw UnimplementedError();
  }
  
  @override
  Future<List<CharacterModel>> getCharacters() {
    return Future.value(const <CharacterModel>[]);
  }
}