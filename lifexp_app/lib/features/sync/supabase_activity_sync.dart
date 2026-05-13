import '../../domain/activity/activity_models.dart';

abstract class ActivitySyncService {
  Future<void> push(ActivityResult result);
}

class DisabledActivitySyncService implements ActivitySyncService {
  const DisabledActivitySyncService();

  @override
  Future<void> push(ActivityResult result) async {}
}
