import 'log_model.dart';
import 'log_repository.dart';

class LogService {
  static final LogService _instance = LogService._internal();
  late final LogRepository _repository;
  bool _initialized = false;

  factory LogService() => _instance;
  LogService._internal();

  Future<void> initialize() async {
    _repository = LogRepository();
    _initialized = true;
    await info('LogService', 'initialize', 'Sistema de logging iniciado.');
  }

  Future<void> error(String source, String operation, String message) => _write('error', source, operation, message);
  Future<void> warning(String source, String operation, String message) => _write('warning', source, operation, message);
  Future<void> info(String source, String operation, String message) => _write('info', source, operation, message);
  Future<void> debug(String source, String operation, String message) => _write('debug', source, operation, message);
  Future<void> handleProviderError(String source, String operation, Object error) => _write('error', source, operation, error.toString());
  Future<void> logSyncOperation(String feature, String operation, bool success) => _write(success ? 'info' : 'warning', feature, operation, success ? 'Sincronização concluída.' : 'Sincronização com pendências.');

  Future<void> cleanupOldLogs({int days = 30}) async {
    if (!_initialized) return;
    await _repository.cleanupOldLogs(days: days);
  }

  Future<void> _write(String level, String source, String operation, String message) async {
    if (!_initialized) return;
    try {
      await _repository.log(LogEntry.create(level: level, source: source, operation: operation, message: message));
    } catch (_) {
      // Falhas de logging não devem interromper o negócio.
    }
  }
}
