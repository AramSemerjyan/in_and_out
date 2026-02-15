import 'package:injectable/injectable.dart';
import 'package:sqflite/sqflite.dart';
import 'dart:convert';

import '../../utils/app_logger.dart';

typedef DbRow = Map<String, Object?>;
typedef DbRows = List<DbRow>;

enum TableName {
  character,
  favoriteCharacter;

  String get value => toString().split('.').last;

  String get createTableSql {
    switch (this) {
      case TableName.character:
        return '''
          CREATE TABLE character (
            id INTEGER PRIMARY KEY,
            name TEXT,
            status TEXT,
            species TEXT,
            type TEXT,
            gender TEXT,
            origin TEXT,
            location TEXT,
            image TEXT,
            episode TEXT,
            url TEXT,
            created TEXT
          )
        ''';
      case TableName.favoriteCharacter:
        return '''
          CREATE TABLE favoriteCharacter (
            id INTEGER PRIMARY KEY
          )
        ''';
    }
  }
}

abstract class StorageServiceBase {
  bool get isInitialized;

  Future<Database> init();

  Future<int> save(TableName table, DbRow values);
  Future<int> delete(
    TableName table, {
    String? where,
    List<Object?>? whereArgs,
  });
  Future<void> batchSave(TableName table, List<DbRow> valuesList);
  Future<DbRows> get(
    TableName table, {
    String? where,
    List<Object?>? whereArgs,
  });
}

@Singleton(as: StorageServiceBase)
class StorageService implements StorageServiceBase {
  Database? _database;

  @override
  bool get isInitialized => _database != null;

  @override
  Future<Database> init() async {
    try {
      if (_database != null) {
        return _database!;
      }

      final dbDirectory = await getDatabasesPath();
      final dbPath = '$dbDirectory/rick_and_morty.db';

      _database = await openDatabase(
        dbPath,
        version: 1,
        onCreate: (db, version) async {
          for (final table in TableName.values) {
            await db.execute(table.createTableSql);
          }
        },
      );

      return _database!;
    } catch (e) {
      AppLogger.error(e, title: 'StorageService: init');
      rethrow;
    }
  }

  Future<Database> get _db async {
    final db = _database;
    if (db == null) {
      throw StateError(
        'StorageService is not initialized. Call init(...) before using it.',
      );
    }
    return db;
  }

  @override
  Future<void> batchSave(TableName table, List<DbRow> valuesList) async {
    try {
      final db = await _db;
      final batch = db.batch();
      for (final values in valuesList) {
        batch.insert(
          table.value,
          _serializeRow(values),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      await batch.commit(noResult: true);
    } catch (e) {
      AppLogger.error(e, title: 'StorageService: batchSave');
      rethrow;
    }
  }

  @override
  Future<int> save(TableName table, DbRow values) async {
    try {
      final db = await _db;
      return db.insert(
        table.value,
        _serializeRow(values),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      AppLogger.error(e, title: 'StorageService: save');
      rethrow;
    }
  }

  @override
  Future<int> delete(
    TableName table, {
    String? where,
    List<Object?>? whereArgs,
  }) async {
    try {
      final db = await _db;
      return db.delete(table.value, where: where, whereArgs: whereArgs);
    } catch (e) {
      AppLogger.error(e, title: 'StorageService: delete');
      rethrow;
    }
  }

  @override
  Future<DbRows> get(
    TableName table, {
    String? where,
    List<Object?>? whereArgs,
  }) async {
    try {
      final db = await _db;
      final results = await db.query(
        table.value,
        where: where,
        whereArgs: whereArgs,
      );
      return results
          .map((row) => _deserializeRow(Map<String, Object?>.from(row)))
          .toList(growable: false);
    } catch (e) {
      AppLogger.error(e, title: 'StorageService: get');
      rethrow;
    }
  }

  Map<String, Object?> _serializeRow(Map<String, Object?> row) {
    final result = <String, Object?>{};
    row.forEach((key, value) {
      if (value is Map || value is List) {
        result[key] = jsonEncode(value);
      } else {
        result[key] = value;
      }
    });
    return result;
  }

  Map<String, Object?> _deserializeRow(Map<String, Object?> row) {
    final result = <String, Object?>{};
    row.forEach((key, value) {
      if ((key == 'origin' || key == 'location' || key == 'episode') &&
          value is String) {
        try {
          result[key] = jsonDecode(value);
        } catch (_) {
          result[key] = value;
        }
      } else {
        result[key] = value;
      }
    });
    return result;
  }
}
