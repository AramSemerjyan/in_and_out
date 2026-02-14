import 'package:in_and_out_20_min_adventure/models/character_model.dart';
import 'package:in_and_out_20_min_adventure/services/storage/storage_service.dart';
import 'package:injectable/injectable.dart';

abstract class CharactersRepo {
  Future<void> saveCharacters({required List<CharacterModel> characters});
  Future<List<CharacterModel>> getCharacters();
}

@Injectable(as: CharactersRepo)
class CharactersRepoImpl implements CharactersRepo {
  final StorageServiceBase _storageServiceBase;

  CharactersRepoImpl(this._storageServiceBase);

  @override
  Future<void> saveCharacters({
    required List<CharacterModel> characters,
  }) async {
    final rows = characters.map((character) => character.toJson()).toList();
    await _storageServiceBase.batchSave(TableName.character, rows);
  }

  @override
  Future<List<CharacterModel>> getCharacters() async {
    final rows = await _storageServiceBase.get(TableName.character);
    return rows.map((row) => CharacterModel.fromJson(row)).toList();
  }
}
