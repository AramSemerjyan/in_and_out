import 'dart:ffi';

import 'package:injectable/injectable.dart';

import '../../models/character_model.dart';
import '../../models/result_page.dart';
import 'api_service.dart';
import 'api_exception.dart';
import 'endpints.dart';

abstract class CharacterAPIService {
  Future<ResultPage<CharacterModel>> fetchCharacters({int page = 1});
}

@Injectable(as: CharacterAPIService)
class CharacterAPIServiceImpl implements CharacterAPIService {
  final ApiServiceBase _apiService;

  late ResultPage<CharacterModel> _cachedResult;

  CharacterAPIServiceImpl(this._apiService);

  @override
  Future<ResultPage<CharacterModel>> fetchCharacters({int page = 1}) async {
    final response = await _apiService.get<Map<String, dynamic>>(
      Endpints.character.path,
      queryParameters: <String, dynamic>{'page': page},
    );

    _cachedResult = ResultPage<CharacterModel>.fromJson(
      response.data ?? {},
      (json) => CharacterModel.fromJson(Map<String, dynamic>.from(json as Map)),
    );

    return _cachedResult;
  }

  Future<ResultPage<CharacterModel>> loadMore() async {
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
  }
}
