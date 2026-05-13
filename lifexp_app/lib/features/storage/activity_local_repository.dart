import 'dart:async';

import '../../domain/activity/activity_models.dart';

abstract class ActivityLocalRepository {
  Future<void> saveResult(ActivityResult result);
  Stream<List<ActivityResult>> watchRecent();
}

class InMemoryActivityLocalRepository implements ActivityLocalRepository {
  final List<ActivityResult> _results = [];
  final StreamController<List<ActivityResult>> _controller =
      StreamController<List<ActivityResult>>.broadcast();

  @override
  Future<void> saveResult(ActivityResult result) async {
    _results.insert(0, result);
    _controller.add(List<ActivityResult>.unmodifiable(_results));
  }

  @override
  Stream<List<ActivityResult>> watchRecent() async* {
    yield List<ActivityResult>.unmodifiable(_results);
    yield* _controller.stream;
  }
}
