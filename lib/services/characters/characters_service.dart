import 'package:in_and_out_20_min_adventure/models/character_model.dart';
import 'package:in_and_out_20_min_adventure/services/networking/character_api_service.dart';
import 'package:in_and_out_20_min_adventure/services/repo/characters_repo.dart';
import 'package:injectable/injectable.dart';

import '../../utils/app_logger.dart';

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
    try {
      final response = await _charactersAPIService.refreshCharacters();

      if (response.results.isNotEmpty) {
        await _charactersRepo.saveCharacters(characters: response.results);
      }

      return response.results;
    } catch (e) {
      AppLogger.error(
        e,
        title: 'CharactersService: Error refreshing characters',
      );
      rethrow;
    }
  }

  @override
  Future<List<CharacterModel>> getCachedCharacters() {
    try {
      return _charactersRepo.getCharacters();
    } catch (e) {
      AppLogger.error(
        e,
        title: 'CharactersService: Error getting cached characters',
      );
      rethrow;
    }
  }

  @override
  Future<List<CharacterModel>> loadMoreCharacters() async {
    try {
      final response = await _charactersAPIService.loadMore();

      if (response.results.isNotEmpty) {
        await _charactersRepo.saveCharacters(characters: response.results);
      }

      return response.results;
    } catch (e) {
      AppLogger.error(
        e,
        title: 'CharactersService: Error loading more characters',
      );
      rethrow;
    }
  }
}
