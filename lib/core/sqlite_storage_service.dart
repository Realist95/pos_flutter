import 'dart:convert';

import 'package:sqflite/sqflite.dart';

import 'failures.dart';
import 'local_storage_service.dart';

/// SQLite-реализация сервисного слоя локального хранилища.
/// Хранит ключ-значение данные в таблице `local_storage`.
class SqliteStorageService implements LocalStorageService {
  Database? _database;

  static const _databaseName = 'pos_flutter_storage.db';
  static const _tableName = 'local_storage';

  Database get _db {
    if (_database == null) {
      throw StateError(
        'SQLite storage is not initialized. Call initialize() first.',
      );
    }
    return _database!;
  }

  @override
  Future<void> initialize() async {
    final dbPath = await getDatabasesPath();
    final path = '$dbPath/$_databaseName';

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName(
            key TEXT PRIMARY KEY,
            value TEXT NOT NULL
          )
        ''');
      },
    );
  }

  String _encode(dynamic value) {
    return jsonEncode(value);
  }

  dynamic _decode(String value) {
    return jsonDecode(value);
  }

  @override
  Future<void> save(String key, dynamic value) async {
    try {
      await _db.insert(_tableName, {
        'key': key,
        'value': _encode(value),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    } catch (e) {
      throw CacheFailure(message: e.toString());
    }
  }

  @override
  Future<dynamic> get(String key) async {
    try {
      final rows = await _db.query(
        _tableName,
        where: 'key = ?',
        whereArgs: [key],
      );

      if (rows.isEmpty) {
        return null;
      }

      final value = rows.first['value'] as String;
      return _decode(value);
    } catch (e) {
      throw CacheFailure(message: e.toString());
    }
  }

  @override
  Future<List<dynamic>> getAll(String collectionName) async {
    try {
      final rows = await _db.query(
        _tableName,
        where: 'key = ? OR key LIKE ?',
        whereArgs: [collectionName, '$collectionName/%'],
      );

      if (rows.isEmpty) {
        return <dynamic>[];
      }

      final decoded = rows
          .map((row) => _decode(row['value'] as String))
          .toList(growable: false);

      if (rows.length == 1 &&
          rows.first['key'] == collectionName &&
          decoded.first is List) {
        return List<dynamic>.from(decoded.first as List);
      }

      return decoded;
    } catch (e) {
      throw CacheFailure(message: e.toString());
    }
  }

  @override
  Future<void> update(String key, dynamic value) async {
    try {
      final rows = await _db.query(
        _tableName,
        where: 'key = ?',
        whereArgs: [key],
      );

      if (rows.isEmpty) {
        await save(key, value);
      } else {
        await _db.update(
          _tableName,
          {'value': _encode(value)},
          where: 'key = ?',
          whereArgs: [key],
        );
      }
    } catch (e) {
      throw CacheFailure(message: e.toString());
    }
  }

  @override
  Future<void> delete(String key) async {
    try {
      await _db.delete(_tableName, where: 'key = ?', whereArgs: [key]);
    } catch (e) {
      throw CacheFailure(message: e.toString());
    }
  }

  @override
  Future<void> deleteCollection(String collectionName) async {
    try {
      await _db.delete(
        _tableName,
        where: 'key = ? OR key LIKE ?',
        whereArgs: [collectionName, '$collectionName/%'],
      );
    } catch (e) {
      throw CacheFailure(message: e.toString());
    }
  }

  @override
  Future<void> clear() async {
    try {
      await _db.delete(_tableName);
    } catch (e) {
      throw CacheFailure(message: e.toString());
    }
  }

  @override
  Future<bool> exists(String key) async {
    try {
      final count = Sqflite.firstIntValue(
        await _db.rawQuery('SELECT COUNT(*) FROM $_tableName WHERE key = ?', [
          key,
        ]),
      );
      return (count ?? 0) > 0;
    } catch (e) {
      throw CacheFailure(message: e.toString());
    }
  }

  @override
  Future<int> count(String collectionName) async {
    try {
      final rows = await _db.query(
        _tableName,
        where: 'key = ? OR key LIKE ?',
        whereArgs: [collectionName, '$collectionName/%'],
      );

      if (rows.length == 1 && rows.first['key'] == collectionName) {
        final decoded = _decode(rows.first['value'] as String);
        if (decoded is List) {
          return decoded.length;
        }
      }

      return rows.length;
    } catch (e) {
      throw CacheFailure(message: e.toString());
    }
  }

  @override
  Future<List<dynamic>> query(
    String collectionName,
    bool Function(dynamic) predicate,
  ) async {
    final items = await getAll(collectionName);
    return items.where(predicate).toList();
  }
}
