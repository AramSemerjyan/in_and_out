import 'package:in_and_out_20_min_adventure/models/character_model.dart';
import 'package:in_and_out_20_min_adventure/services/networking/fetch_character_service.dart';
import 'package:injectable/injectable.dart';

abstract class CharactersService {
  Future<List<CharacterModel>> getCharacters();
}

@Injectable(as: CharactersService)
class CharactersServiceImpl implements CharactersService {
  final FetchCharacterServiceBase _fetchCharacterService;

  CharactersServiceImpl(this._fetchCharacterService);

  @override
  Future<List<CharacterModel>> getCharacters() async {
    final resultPage = await _fetchCharacterService.fetchCharacters();
    return resultPage.results;
  }
}
