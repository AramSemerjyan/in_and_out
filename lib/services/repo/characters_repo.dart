import 'package:in_and_out_20_min_adventure/models/character_model.dart';
import 'package:injectable/injectable.dart';

abstract class CharactersRepo {
  Future<void> saveCharacters({required List<CharacterModel> characters});
  Future<List<CharacterModel>> getCharacters();
}

@Injectable(as: CharactersRepo)
class CharactersRepoImpl implements CharactersRepo {
  @override
  Future<void> saveCharacters({required List<CharacterModel> characters}) async {
  }
  
  @override
  Future<List<CharacterModel>> getCharacters() {
    return Future.value(const <CharacterModel>[]);
  }
}