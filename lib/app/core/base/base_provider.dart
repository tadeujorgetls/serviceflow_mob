import '../http/app_client.dart';
import '../logging/log_service.dart';
import 'base_model.dart';

abstract class BaseProvider<E extends BaseModel<E>> {
  final AppClient client = AppClient();
  final LogService logger = LogService();

  String get endpoint;
  Map<String, dynamic> toExternalFormat(E entity) => entity.toMap();
  E fromExternalFormat(Map<String, dynamic> data);
  Future<bool> validateBeforeSync(E entity) async => true;

  Future<bool> syncToCloud(E entity) async {
    try {
      if (!await validateBeforeSync(entity)) return false;
      await client.post(endpoint, data: toExternalFormat(entity));
      await logger.info(runtimeType.toString(), 'syncToCloud', 'Registro enviado para nuvem.');
      return true;
    } catch (error) {
      await handleError('syncToCloud', error);
      return false;
    }
  }

  Future<List<E>> fetchFromCloud() async {
    try {
      final response = await client.get(endpoint);
      final data = response.data;
      if (data is List) {
        return data.whereType<Map>().map((item) => fromExternalFormat(Map<String, dynamic>.from(item))).toList();
      }
      return [];
    } catch (error) {
      await handleError('fetchFromCloud', error);
      return [];
    }
  }

  Future<E> resolveConflict(E local, E remote) async {
    final localDate = local.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
    final remoteDate = remote.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
    return remoteDate.isAfter(localDate) ? remote : local;
  }

  Future<void> handleError(String operation, Object error) {
    return logger.error(runtimeType.toString(), operation, error.toString());
  }
}
