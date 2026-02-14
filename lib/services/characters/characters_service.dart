import 'package:in_and_out_20_min_adventure/models/character_model.dart';
import 'package:in_and_out_20_min_adventure/services/networking/fetch_character_service.dart';
import 'package:in_and_out_20_min_adventure/services/repo/characters_repo.dart';
import 'package:injectable/injectable.dart';

abstract class CharactersService {
  Future<List<CharacterModel>> getCachedCharacters();
  Future<List<CharacterModel>> fetchCharacters();
}

@Injectable(as: CharactersService)
class CharactersServiceImpl implements CharactersService {
  final FetchCharacterServiceBase _fetchCharacterService;
  final CharactersRepo _charactersRepo;

  CharactersServiceImpl(this._fetchCharacterService, this._charactersRepo);

  @override
  Future<List<CharacterModel>> fetchCharacters() async {
    final response = await _fetchCharacterService.fetchCharacters();

    if (response.results.isNotEmpty) {
      _charactersRepo.saveCharacters(characters: response.results);
    }
    
    return response.results;
  }
  
  @override
  Future<List<CharacterModel>> getCachedCharacters() {
    return _charactersRepo.getCharacters();
  }
}
