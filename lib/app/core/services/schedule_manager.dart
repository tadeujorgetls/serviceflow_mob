import '../base/sync_schedule.dart';

class ScheduleManager {
  static final ScheduleManager _instance = ScheduleManager._internal();
  final Map<String, SyncSchedule> _schedules = {};

  factory ScheduleManager() => _instance;
  ScheduleManager._internal();

  void registerSchedule(SyncSchedule schedule) => _schedules[schedule.featureName] = schedule;

  Future<void> initialize() async {
    for (final schedule in _schedules.values) {
      await schedule.start();
    }
  }

  Future<void> syncAll() async {
    for (final schedule in _schedules.values) {
      await schedule.syncNow();
    }
  }

  Future<void> syncFeature(String name) async {
    await _schedules[name]?.syncNow();
  }

  void stopAll() {
    for (final schedule in _schedules.values) {
      schedule.stop();
    }
  }

  Map<String, dynamic> getStatus() => {'schedules': _schedules.length, 'features': _schedules.keys.toList()};
  List<String> getRegisteredFeatures() => _schedules.keys.toList();
}
