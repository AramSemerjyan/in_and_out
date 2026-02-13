import 'package:injectable/injectable.dart';
import 'package:sqflite/sqflite.dart';

typedef DbRow = Map<String, Object?>;
typedef DbRows = List<DbRow>;

abstract class StorageServiceBase {
  bool get isInitialized;

  Future<Database> init({
    required String databaseName,
    int version = 1,
    OnDatabaseConfigureFn? onConfigure,
    OnDatabaseCreateFn? onCreate,
    OnDatabaseVersionChangeFn? onUpgrade,
    OnDatabaseVersionChangeFn? onDowngrade,
    OnDatabaseOpenFn? onOpen,
    bool singleInstance = true,
    bool enableForeignKeys = true,
  });

  Future<int> insert(
    String table,
    DbRow values, {
    String? nullColumnHack,
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.replace,
  });

  Future<DbRows> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  });

  Future<DbRow?> queryById(
    String table,
    Object id, {
    String idColumn = 'id',
    List<String>? columns,
  });

  Future<int> update(
    String table,
    DbRow values, {
    String? where,
    List<Object?>? whereArgs,
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.abort,
  });

  Future<int> delete(String table, {String? where, List<Object?>? whereArgs});

  Future<int> count(String table, {String? where, List<Object?>? whereArgs});

  Future<void> clearTable(String table);

  Future<void> execute(String sql, [List<Object?>? arguments]);

  Future<DbRows> rawQuery(String sql, [List<Object?>? arguments]);

  Future<int> rawInsert(String sql, [List<Object?>? arguments]);

  Future<int> rawUpdate(String sql, [List<Object?>? arguments]);

  Future<int> rawDelete(String sql, [List<Object?>? arguments]);

  Future<T> transaction<T>(Future<T> Function(Transaction txn) action);

  Future<void> close();

  Future<void> deleteDatabaseFile();
}

@LazySingleton(as: StorageServiceBase)
class StorageService implements StorageServiceBase {
  Database? _database;
  String? _dbPath;

  @override
  bool get isInitialized => _database != null;

  @override
  Future<Database> init({
    required String databaseName,
    int version = 1,
    OnDatabaseConfigureFn? onConfigure,
    OnDatabaseCreateFn? onCreate,
    OnDatabaseVersionChangeFn? onUpgrade,
    OnDatabaseVersionChangeFn? onDowngrade,
    OnDatabaseOpenFn? onOpen,
    bool singleInstance = true,
    bool enableForeignKeys = true,
  }) async {
    if (_database != null) {
      return _database!;
    }

    final dbDirectory = await getDatabasesPath();
    final dbPath = '$dbDirectory/$databaseName';

    _database = await openDatabase(
      dbPath,
      version: version,
      singleInstance: singleInstance,
      onConfigure: (db) async {
        if (enableForeignKeys) {
          await db.execute('PRAGMA foreign_keys = ON');
        }
        if (onConfigure != null) {
          await onConfigure(db);
        }
      },
      onCreate: onCreate,
      onUpgrade: onUpgrade,
      onDowngrade: onDowngrade,
      onOpen: onOpen,
    );

    _dbPath = dbPath;
    return _database!;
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
  Future<int> insert(
    String table,
    DbRow values, {
    String? nullColumnHack,
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.replace,
  }) async {
    final db = await _db;
    return db.insert(
      table,
      values,
      nullColumnHack: nullColumnHack,
      conflictAlgorithm: conflictAlgorithm,
    );
  }

  @override
  Future<DbRows> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    final db = await _db;
    final results = await db.query(
      table,
      distinct: distinct,
      columns: columns,
      where: where,
      whereArgs: whereArgs,
      groupBy: groupBy,
      having: having,
      orderBy: orderBy,
      limit: limit,
      offset: offset,
    );
    return results
        .map((row) => Map<String, Object?>.from(row))
        .toList(growable: false);
  }

  @override
  Future<DbRow?> queryById(
    String table,
    Object id, {
    String idColumn = 'id',
    List<String>? columns,
  }) async {
    final rows = await query(
      table,
      columns: columns,
      where: '$idColumn = ?',
      whereArgs: <Object?>[id],
      limit: 1,
    );
    if (rows.isEmpty) {
      return null;
    }
    return rows.first;
  }

  @override
  Future<int> update(
    String table,
    DbRow values, {
    String? where,
    List<Object?>? whereArgs,
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.abort,
  }) async {
    final db = await _db;
    return db.update(
      table,
      values,
      where: where,
      whereArgs: whereArgs,
      conflictAlgorithm: conflictAlgorithm,
    );
  }

  @override
  Future<int> delete(
    String table, {
    String? where,
    List<Object?>? whereArgs,
  }) async {
    final db = await _db;
    return db.delete(table, where: where, whereArgs: whereArgs);
  }

  @override
  Future<int> count(
    String table, {
    String? where,
    List<Object?>? whereArgs,
  }) async {
    final db = await _db;
    final result = await db.query(
      table,
      columns: const <String>['COUNT(*) AS total'],
      where: where,
      whereArgs: whereArgs,
      limit: 1,
    );
    if (result.isEmpty) {
      return 0;
    }
    return (result.first['total'] as num?)?.toInt() ?? 0;
  }

  @override
  Future<void> clearTable(String table) async {
    final db = await _db;
    await db.delete(table);
  }

  @override
  Future<void> execute(String sql, [List<Object?>? arguments]) async {
    final db = await _db;
    await db.execute(sql, arguments);
  }

  @override
  Future<DbRows> rawQuery(String sql, [List<Object?>? arguments]) async {
    final db = await _db;
    final results = await db.rawQuery(sql, arguments);
    return results
        .map((row) => Map<String, Object?>.from(row))
        .toList(growable: false);
  }

  @override
  Future<int> rawInsert(String sql, [List<Object?>? arguments]) async {
    final db = await _db;
    return db.rawInsert(sql, arguments);
  }

  @override
  Future<int> rawUpdate(String sql, [List<Object?>? arguments]) async {
    final db = await _db;
    return db.rawUpdate(sql, arguments);
  }

  @override
  Future<int> rawDelete(String sql, [List<Object?>? arguments]) async {
    final db = await _db;
    return db.rawDelete(sql, arguments);
  }

  @override
  Future<T> transaction<T>(Future<T> Function(Transaction txn) action) async {
    final db = await _db;
    return db.transaction<T>(action);
  }

  @override
  Future<void> close() async {
    if (_database == null) {
      return;
    }
    await _database!.close();
    _database = null;
  }

  @override
  Future<void> deleteDatabaseFile() async {
    final currentDbPath = _dbPath;
    if (currentDbPath == null) {
      throw StateError(
        'StorageService has no database path. Call init(...) first.',
      );
    }

    await close();
    await deleteDatabase(currentDbPath);
  }
}
