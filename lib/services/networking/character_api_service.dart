import 'package:in_and_out_20_min_adventure/utils/app_logger.dart';
import 'package:injectable/injectable.dart';

import '../../models/character_model.dart';
import '../../models/result_page.dart';
import 'api_service.dart';
import 'endpints.dart';

abstract class CharacterAPIService {
  Future<ResultPage<CharacterModel>> refreshCharacters();
  Future<ResultPage<CharacterModel>> loadMore();
}

@Injectable(as: CharacterAPIService)
class CharacterAPIServiceImpl implements CharacterAPIService {
  final ApiServiceBase _apiService;

  late ResultPage<CharacterModel> _cachedResult;

  CharacterAPIServiceImpl(this._apiService);

  @override
  Future<ResultPage<CharacterModel>> refreshCharacters() async {
    try {
          final response = await _apiService.get<Map<String, dynamic>>(
      Endpints.character.path,
      queryParameters: <String, dynamic>{'page': 1},
    );

    _cachedResult = ResultPage<CharacterModel>.fromJson(
      response.data ?? {},
      (json) => CharacterModel.fromJson(Map<String, dynamic>.from(json as Map)),
    );

    return _cachedResult;
    } catch (e) {
      AppLogger.error(  
        e,
        title: 'CharacterAPIService: Error refreshing characters',
      );
      rethrow;
    }
  }

  @override
  Future<ResultPage<CharacterModel>> loadMore() async {
    try {
          if (_cachedResult.info.canLoadMore) {
      final page = _cachedResult.info.currentPage + 1;
      final response = await _apiService.get<Map<String, dynamic>>(
        Endpints.character.path,
        queryParameters: <String, dynamic>{'page': page},
      );

      final responsePage = ResultPage<CharacterModel>.fromJson(
        response.data ?? {},
        (json) =>
            CharacterModel.fromJson(Map<String, dynamic>.from(json as Map)),
      );

      _cachedResult = _cachedResult.copy(
        info: _cachedResult.info.copy(currentPage: page),
        results: _cachedResult.results + responsePage.results,
      );
    }
    return _cachedResult;
    } catch (e) {
      AppLogger.error(  
        e,
        title: 'CharacterAPIService: Error loading more characters',
      );
      rethrow;
    }
  }
}
