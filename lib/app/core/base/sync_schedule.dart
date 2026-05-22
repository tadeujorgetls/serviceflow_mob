abstract class SyncSchedule {
  String get featureName;
  Future<void> start();
  void stop();
  Future<void> syncNow();
}
