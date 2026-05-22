import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

import '../helpers/app_config.dart';
import '../logging/log_service.dart';
import 'base_model.dart';
import 'base_provider.dart';
import 'base_repository.dart';
import 'sync_schedule.dart';

abstract class BaseSchedule<E extends BaseModel<E>, R extends BaseRepository<E>, P extends BaseProvider<E>> implements SyncSchedule {
  final R repository;
  final P provider;
  final LogService logger = LogService();
  Timer? _timer;

  BaseSchedule(this.repository, this.provider);

  @override
  String get featureName;
  Duration get syncInterval => AppConfig.defaultSyncInterval;

  @override
  Future<void> start() async {
    _timer?.cancel();
    _timer = Timer.periodic(syncInterval, (_) => syncNow());
    await logger.info(featureName, 'start', 'Schedule iniciado.');
  }

  @override
  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  Future<void> syncNow() async {
    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity.contains(ConnectivityResult.none)) {
      await logger.warning(featureName, 'syncNow', 'Sem conexão. Sincronização adiada.');
      return;
    }
    await uploadPendingChanges();
    await downloadUpdates();
  }

  Future<void> uploadPendingChanges() async {
    final pending = await repository.findAllPendingSync();
    for (final item in pending) {
      final success = await provider.syncToCloud(item);
      if (success && item.id != null) await repository.markSynced(item.id!);
    }
    await logger.logSyncOperation(featureName, 'uploadPendingChanges', true);
  }

  Future<void> downloadUpdates() async {
    final remoteItems = await provider.fetchFromCloud();
    for (final item in remoteItems) {
      await repository.insertOrUpdate(item.copyWith(isSync: 1));
    }
    await logger.logSyncOperation(featureName, 'downloadUpdates', true);
  }
}
