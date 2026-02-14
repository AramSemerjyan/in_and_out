import 'package:in_and_out_20_min_adventure/models/character_model.dart';
import 'package:in_and_out_20_min_adventure/services/networking/character_api_service.dart';
import 'package:in_and_out_20_min_adventure/services/repo/characters_repo.dart';
import 'package:injectable/injectable.dart';

abstract class CharactersService {
  Future<List<CharacterModel>> getCachedCharacters();

  Future<List<CharacterModel>> refreshCharacters();
  Future<List<CharacterModel>> loadMoreCharacters();
}

@Injectable(as: CharactersService)
class CharactersServiceImpl implements CharactersService {
  final CharacterAPIService _charactersAPIService;
  final CharactersRepo _charactersRepo;

  CharactersServiceImpl(this._charactersAPIService, this._charactersRepo);

  @override
  Future<List<CharacterModel>> refreshCharacters() async {
    final response = await _charactersAPIService.refreshCharacters();

    if (response.results.isNotEmpty) {
      _charactersRepo.saveCharacters(characters: response.results);
    }

    return response.results;
  }

  @override
  Future<List<CharacterModel>> getCachedCharacters() {
    return _charactersRepo.getCharacters();
  }

  @override
  Future<List<CharacterModel>> loadMoreCharacters() async {
    final result = await _charactersAPIService.loadMore();
    if (result.results.isNotEmpty) {
      _charactersRepo.saveCharacters(characters: result.results);
    }
    return result.results;
  }
}
