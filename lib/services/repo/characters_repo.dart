import 'package:in_and_out_20_min_adventure/models/character_model.dart';
import 'package:in_and_out_20_min_adventure/services/storage/storage_service.dart';
import 'package:in_and_out_20_min_adventure/utils/app_logger.dart';
import 'package:injectable/injectable.dart';

abstract class CharactersRepo {
  Future<void> saveCharacters({required List<CharacterModel> characters});
  Future<List<CharacterModel>> getCharacters();

  Future<void> saveFavoriteCharacterId(int id);
  Future<void> removeFavoriteCharacterId(int id);
  Future<Set<int>> getFavoriteCharacterIds();
  Future<List<CharacterModel>> getFavoriteCharacters();
}

@Injectable(as: CharactersRepo)
class CharactersRepoImpl implements CharactersRepo {
  final StorageServiceBase _storageServiceBase;

  CharactersRepoImpl(this._storageServiceBase);

  @override
  Future<void> saveCharacters({
    required List<CharacterModel> characters,
  }) async {
    try {
      final rows = characters.map((character) => character.toJson()).toList();
      await _storageServiceBase.batchSave(TableName.character, rows);
    } catch (e) {
      AppLogger.error(e, title: 'CharactersRepo: saveCharacters');
      rethrow;
    }
  }

  @override
  Future<List<CharacterModel>> getCharacters() async {
    try {
      final rows = await _storageServiceBase.get(TableName.character);
      return rows.map((row) => CharacterModel.fromJson(row)).toList();
    } catch (e) {
      AppLogger.error(e, title: 'CharactersRepo: Error getCharacters');
      rethrow;
    }
  }

  @override
  Future<void> saveFavoriteCharacterId(int id) {
    try {
      return _storageServiceBase.save(TableName.favoriteCharacter, {'id': id});
    } catch (e) {
      AppLogger.error(e, title: 'CharactersRepo: saveFavoriteCharacterId');
      rethrow;
    }
  }

  @override
  Future<Set<int>> getFavoriteCharacterIds() async {
    try {
      final rows = await _storageServiceBase.get(TableName.favoriteCharacter);
      return rows.map((row) => row['id'] as int).toSet();
    } catch (e) {
      AppLogger.error(e, title: 'CharactersRepo: getFavoriteCharacterIds');
      rethrow;
    }
  }

  @override
  Future<void> removeFavoriteCharacterId(int id) {
    try {
      return _storageServiceBase.delete(
        TableName.favoriteCharacter,
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      AppLogger.error(e, title: 'CharactersRepo: removeFavoriteCharacterId');
      rethrow;
    }
  }

  @override
  Future<List<CharacterModel>> getFavoriteCharacters() async {
    try {
      final rows = await _storageServiceBase.get(
        TableName.character,
        where: 'id IN (SELECT id FROM favoriteCharacter)',
      );

      return rows.map((row) => CharacterModel.fromJson(row)).toList();
    } catch (e) {
      AppLogger.error(e, title: 'CharactersRepo: getFavoriteCharacters');
      rethrow;
    }
  }
}
