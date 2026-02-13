import 'package:injectable/injectable.dart';

import '../../models/character_model.dart';
import '../../models/result_page.dart';
import 'api_service.dart';
import 'api_exception.dart';
import 'endpints.dart';

abstract class FetchCharacterServiceBase {
  Future<ResultPage<CharacterModel>> fetchCharacters({int page = 1});
}

@Injectable(as: FetchCharacterServiceBase)
class FetchCharacterService implements FetchCharacterServiceBase {
  final ApiServiceBase _apiService;
  
  FetchCharacterService(this._apiService);

  @override
  Future<ResultPage<CharacterModel>> fetchCharacters({int page = 1}) async {
    final response = await _apiService.get<Map<String, dynamic>>(
      Endpints.character.path,
      queryParameters: <String, dynamic>{'page': page},
    );

    final data = response.data;
    if (data == null) {
      throw ApiException.invalidResponse('Character response body is empty.');
    }

    return ResultPage<CharacterModel>.fromJson(
      data,
      (json) => CharacterModel.fromJson(Map<String, dynamic>.from(json as Map)),
    );
  }
}
