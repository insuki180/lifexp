import 'package:isar_community/isar.dart';

part 'isar_models.g.dart';

@collection
class ActivityRecord {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String activityId;

  late String text;
  late DateTime createdAt;
  late String syncStatus;
  late String evaluationStatus;
  late int xpAwarded;
  late double noveltyScore;
  late double similarityScore;
  late String semanticCluster;
  late String explanation;
  late String embeddingHash;
}
