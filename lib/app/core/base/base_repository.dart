import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';

import '../helpers/database_helper.dart';
import 'base_model.dart';

abstract class BaseRepository<E extends BaseModel<E>> {
  final DbHelper dbHelper = DbHelper();

  static final Map<String, List<Map<String, dynamic>>> _webTables = {};
  static final Map<String, int> _webIds = {};

  String get tableName;
  E fromMap(Map<String, dynamic> map);
  Future<Database> get db async => dbHelper.database;

  bool get useMemoryDatabase => kIsWeb;
  bool get _useMemoryDatabase => useMemoryDatabase;

  List<Map<String, dynamic>> get _webTable => _webTables.putIfAbsent(tableName, () => <Map<String, dynamic>>[]);

  int _nextWebId() {
    final next = (_webIds[tableName] ?? 0) + 1;
    _webIds[tableName] = next;
    return next;
  }

  Future<int> insert(E item) async {
    final data = Map<String, dynamic>.from(item.toMap());

    if (_useMemoryDatabase) {
      data['id'] ??= _nextWebId();
      data['created_at'] ??= DateTime.now().toIso8601String();
      _webTable.removeWhere((row) => row['id'] == data['id']);
      _webTable.add(data);
      return data['id'] as int;
    }

    final database = await db;
    if (data['id'] == null) data.remove('id');
    return database.insert(tableName, data, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<int> update(E item) async {
    if (item.id == null) throw ArgumentError('Não é possível atualizar registro sem ID.');

    if (_useMemoryDatabase) {
      final index = _webTable.indexWhere((row) => row['id'] == item.id);
      if (index == -1) return 0;
      _webTable[index] = Map<String, dynamic>.from(item.toMap());
      return 1;
    }

    final database = await db;
    return database.update(tableName, item.toMap(), where: 'id = ?', whereArgs: [item.id]);
  }

  Future<int> delete(int id) async {
    if (_useMemoryDatabase) {
      final index = _webTable.indexWhere((row) => row['id'] == id);
      if (index == -1) return 0;
      final row = Map<String, dynamic>.from(_webTable[index]);
      row['ativo'] = 0;
      row['is_sync'] = 0;
      _webTable[index] = row;
      return 1;
    }

    final database = await db;
    try {
      return database.update(tableName, {'ativo': 0, 'is_sync': 0}, where: 'id = ?', whereArgs: [id]);
    } catch (_) {
      return database.delete(tableName, where: 'id = ?', whereArgs: [id]);
    }
  }

  Future<E?> findById(int id) async {
    if (_useMemoryDatabase) {
      final rows = _webTable.where((row) => row['id'] == id).toList();
      return rows.isEmpty ? null : fromMap(rows.first);
    }

    final database = await db;
    final result = await database.query(tableName, where: 'id = ?', whereArgs: [id], limit: 1);
    if (result.isEmpty) return null;
    return fromMap(result.first);
  }

  Future<List<E>> findAll() async {
    if (_useMemoryDatabase) {
      final rows = List<Map<String, dynamic>>.from(_webTable);
      rows.sort((a, b) => ((b['id'] ?? 0) as int).compareTo((a['id'] ?? 0) as int));
      return rows.map(fromMap).toList();
    }

    final database = await db;
    final result = await database.query(tableName, orderBy: 'id DESC');
    return result.map(fromMap).toList();
  }

  Future<List<E>> findAllActive() async {
    if (_useMemoryDatabase) {
      final rows = _webTable.where((row) => row['ativo'] == null || row['ativo'] == 1).toList();
      rows.sort((a, b) => ((b['id'] ?? 0) as int).compareTo((a['id'] ?? 0) as int));
      return rows.map(fromMap).toList();
    }

    final database = await db;
    try {
      final result = await database.query(tableName, where: 'ativo = ?', whereArgs: [1], orderBy: 'id DESC');
      return result.map(fromMap).toList();
    } catch (_) {
      return findAll();
    }
  }

  Future<List<E>> findAllPendingSync() async {
    if (_useMemoryDatabase) {
      final rows = _webTable.where((row) => row['is_sync'] == 0).toList();
      rows.sort((a, b) => ((a['id'] ?? 0) as int).compareTo((b['id'] ?? 0) as int));
      return rows.map(fromMap).toList();
    }

    final database = await db;
    final result = await database.query(tableName, where: 'is_sync = ?', whereArgs: [0], orderBy: 'id ASC');
    return result.map(fromMap).toList();
  }

  Future<int> markSynced(int id) async {
    if (_useMemoryDatabase) {
      final index = _webTable.indexWhere((row) => row['id'] == id);
      if (index == -1) return 0;
      final row = Map<String, dynamic>.from(_webTable[index]);
      row['is_sync'] = 1;
      _webTable[index] = row;
      return 1;
    }

    final database = await db;
    return database.update(tableName, {'is_sync': 1}, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> insertOrUpdate(E item) async {
    if (item.id == null) return insert(item);
    final current = await findById(item.id!);
    return current == null ? insert(item) : update(item);
  }
}
