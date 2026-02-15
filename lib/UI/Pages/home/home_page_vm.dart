import 'package:in_and_out_20_min_adventure/app/app_notifier.dart';
import 'package:in_and_out_20_min_adventure/models/character_model.dart';
import 'package:in_and_out_20_min_adventure/services/characters/characters_service.dart';
import 'package:injectable/injectable.dart';

abstract class HomePageVM extends AppNotifier<List<CharacterModel>> {
  Future<void> refreshCharacters();
  Future<void> loadMoreCharacters();
}

@Injectable(as: HomePageVM)
class HomePageVMImpl extends HomePageVM {
  final CharactersService _charactersService;

  HomePageVMImpl(this._charactersService) {
    _fetch();
  }

  Future<void> _fetch() async {
    try {
      loadingState();
      final characters = await _charactersService.getCachedCharacters();
      if (characters.isNotEmpty) {
        successState(characters);
      }

      final fetchedCharacters = await _charactersService.refreshCharacters();
      successState(fetchedCharacters);
    } catch (e) {
      errorState(e.toString());
    }
  }

  @override
  Future<void> refreshCharacters() async {
    final characters = await _charactersService.refreshCharacters();
    successState(characters);
  }

  @override
  Future<void> loadMoreCharacters() async {
    final moreCharacters = await _charactersService.loadMoreCharacters();
    successState(moreCharacters);
  }
}
