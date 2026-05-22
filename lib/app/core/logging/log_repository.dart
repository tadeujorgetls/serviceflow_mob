import 'package:flutter/foundation.dart';

import '../base/base_repository.dart';
import 'log_model.dart';

class LogRepository extends BaseRepository<LogEntry> {
  @override
  String get tableName => 'system_logs';

  @override
  LogEntry fromMap(Map<String, dynamic> map) => LogEntry.fromMap(map);

  Future<int> log(LogEntry entry) => insert(entry);

  Future<int> cleanupOldLogs({int days = 30}) async {
    if (kIsWeb) return 0;

    final database = await db;
    final limit = DateTime.now().subtract(Duration(days: days)).toIso8601String();
    return database.delete(tableName, where: 'timestamp < ?', whereArgs: [limit]);
  }
}
