// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'isar_models.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetActivityRecordCollection on Isar {
  IsarCollection<ActivityRecord> get activityRecords => this.collection();
}

const ActivityRecordSchema = CollectionSchema(
  name: r'ActivityRecord',
  id: -5504051165367630394,
  properties: {
    r'activityId': PropertySchema(
      id: 0,
      name: r'activityId',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'embeddingHash': PropertySchema(
      id: 2,
      name: r'embeddingHash',
      type: IsarType.string,
    ),
    r'evaluationStatus': PropertySchema(
      id: 3,
      name: r'evaluationStatus',
      type: IsarType.string,
    ),
    r'explanation': PropertySchema(
      id: 4,
      name: r'explanation',
      type: IsarType.string,
    ),
    r'noveltyScore': PropertySchema(
      id: 5,
      name: r'noveltyScore',
      type: IsarType.double,
    ),
    r'semanticCluster': PropertySchema(
      id: 6,
      name: r'semanticCluster',
      type: IsarType.string,
    ),
    r'similarityScore': PropertySchema(
      id: 7,
      name: r'similarityScore',
      type: IsarType.double,
    ),
    r'syncStatus': PropertySchema(
      id: 8,
      name: r'syncStatus',
      type: IsarType.string,
    ),
    r'text': PropertySchema(id: 9, name: r'text', type: IsarType.string),
    r'xpAwarded': PropertySchema(
      id: 10,
      name: r'xpAwarded',
      type: IsarType.long,
    ),
  },

  estimateSize: _activityRecordEstimateSize,
  serialize: _activityRecordSerialize,
  deserialize: _activityRecordDeserialize,
  deserializeProp: _activityRecordDeserializeProp,
  idName: r'id',
  indexes: {
    r'activityId': IndexSchema(
      id: 8968520805042838249,
      name: r'activityId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'activityId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _activityRecordGetId,
  getLinks: _activityRecordGetLinks,
  attach: _activityRecordAttach,
  version: '3.3.2',
);

int _activityRecordEstimateSize(
  ActivityRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.activityId.length * 3;
  bytesCount += 3 + object.embeddingHash.length * 3;
  bytesCount += 3 + object.evaluationStatus.length * 3;
  bytesCount += 3 + object.explanation.length * 3;
  bytesCount += 3 + object.semanticCluster.length * 3;
  bytesCount += 3 + object.syncStatus.length * 3;
  bytesCount += 3 + object.text.length * 3;
  return bytesCount;
}

void _activityRecordSerialize(
  ActivityRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.activityId);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeString(offsets[2], object.embeddingHash);
  writer.writeString(offsets[3], object.evaluationStatus);
  writer.writeString(offsets[4], object.explanation);
  writer.writeDouble(offsets[5], object.noveltyScore);
  writer.writeString(offsets[6], object.semanticCluster);
  writer.writeDouble(offsets[7], object.similarityScore);
  writer.writeString(offsets[8], object.syncStatus);
  writer.writeString(offsets[9], object.text);
  writer.writeLong(offsets[10], object.xpAwarded);
}

ActivityRecord _activityRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ActivityRecord();
  object.activityId = reader.readString(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.embeddingHash = reader.readString(offsets[2]);
  object.evaluationStatus = reader.readString(offsets[3]);
  object.explanation = reader.readString(offsets[4]);
  object.id = id;
  object.noveltyScore = reader.readDouble(offsets[5]);
  object.semanticCluster = reader.readString(offsets[6]);
  object.similarityScore = reader.readDouble(offsets[7]);
  object.syncStatus = reader.readString(offsets[8]);
  object.text = reader.readString(offsets[9]);
  object.xpAwarded = reader.readLong(offsets[10]);
  return object;
}

P _activityRecordDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readDouble(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readDouble(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _activityRecordGetId(ActivityRecord object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _activityRecordGetLinks(ActivityRecord object) {
  return [];
}

void _activityRecordAttach(
  IsarCollection<dynamic> col,
  Id id,
  ActivityRecord object,
) {
  object.id = id;
}

extension ActivityRecordByIndex on IsarCollection<ActivityRecord> {
  Future<ActivityRecord?> getByActivityId(String activityId) {
    return getByIndex(r'activityId', [activityId]);
  }

  ActivityRecord? getByActivityIdSync(String activityId) {
    return getByIndexSync(r'activityId', [activityId]);
  }

  Future<bool> deleteByActivityId(String activityId) {
    return deleteByIndex(r'activityId', [activityId]);
  }

  bool deleteByActivityIdSync(String activityId) {
    return deleteByIndexSync(r'activityId', [activityId]);
  }

  Future<List<ActivityRecord?>> getAllByActivityId(
    List<String> activityIdValues,
  ) {
    final values = activityIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'activityId', values);
  }

  List<ActivityRecord?> getAllByActivityIdSync(List<String> activityIdValues) {
    final values = activityIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'activityId', values);
  }

  Future<int> deleteAllByActivityId(List<String> activityIdValues) {
    final values = activityIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'activityId', values);
  }

  int deleteAllByActivityIdSync(List<String> activityIdValues) {
    final values = activityIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'activityId', values);
  }

  Future<Id> putByActivityId(ActivityRecord object) {
    return putByIndex(r'activityId', object);
  }

  Id putByActivityIdSync(ActivityRecord object, {bool saveLinks = true}) {
    return putByIndexSync(r'activityId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByActivityId(List<ActivityRecord> objects) {
    return putAllByIndex(r'activityId', objects);
  }

  List<Id> putAllByActivityIdSync(
    List<ActivityRecord> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'activityId', objects, saveLinks: saveLinks);
  }
}

extension ActivityRecordQueryWhereSort
    on QueryBuilder<ActivityRecord, ActivityRecord, QWhere> {
  QueryBuilder<ActivityRecord, ActivityRecord, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ActivityRecordQueryWhere
    on QueryBuilder<ActivityRecord, ActivityRecord, QWhereClause> {
  QueryBuilder<ActivityRecord, ActivityRecord, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterWhereClause> idNotEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterWhereClause>
  activityIdEqualTo(String activityId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'activityId', value: [activityId]),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterWhereClause>
  activityIdNotEqualTo(String activityId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'activityId',
                lower: [],
                upper: [activityId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'activityId',
                lower: [activityId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'activityId',
                lower: [activityId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'activityId',
                lower: [],
                upper: [activityId],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension ActivityRecordQueryFilter
    on QueryBuilder<ActivityRecord, ActivityRecord, QFilterCondition> {
  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  activityIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'activityId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  activityIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'activityId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  activityIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'activityId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  activityIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'activityId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  activityIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'activityId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  activityIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'activityId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  activityIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'activityId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  activityIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'activityId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  activityIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'activityId', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  activityIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'activityId', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  embeddingHashEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'embeddingHash',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  embeddingHashGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'embeddingHash',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  embeddingHashLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'embeddingHash',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  embeddingHashBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'embeddingHash',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  embeddingHashStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'embeddingHash',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  embeddingHashEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'embeddingHash',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  embeddingHashContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'embeddingHash',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  embeddingHashMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'embeddingHash',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  embeddingHashIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'embeddingHash', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  embeddingHashIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'embeddingHash', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  evaluationStatusEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'evaluationStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  evaluationStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'evaluationStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  evaluationStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'evaluationStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  evaluationStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'evaluationStatus',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  evaluationStatusStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'evaluationStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  evaluationStatusEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'evaluationStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  evaluationStatusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'evaluationStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  evaluationStatusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'evaluationStatus',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  evaluationStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'evaluationStatus', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  evaluationStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'evaluationStatus', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  explanationEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'explanation',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  explanationGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'explanation',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  explanationLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'explanation',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  explanationBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'explanation',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  explanationStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'explanation',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  explanationEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'explanation',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  explanationContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'explanation',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  explanationMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'explanation',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  explanationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'explanation', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  explanationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'explanation', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  noveltyScoreEqualTo(double value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'noveltyScore',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  noveltyScoreGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'noveltyScore',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  noveltyScoreLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'noveltyScore',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  noveltyScoreBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'noveltyScore',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  semanticClusterEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'semanticCluster',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  semanticClusterGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'semanticCluster',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  semanticClusterLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'semanticCluster',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  semanticClusterBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'semanticCluster',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  semanticClusterStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'semanticCluster',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  semanticClusterEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'semanticCluster',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  semanticClusterContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'semanticCluster',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  semanticClusterMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'semanticCluster',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  semanticClusterIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'semanticCluster', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  semanticClusterIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'semanticCluster', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  similarityScoreEqualTo(double value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'similarityScore',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  similarityScoreGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'similarityScore',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  similarityScoreLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'similarityScore',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  similarityScoreBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'similarityScore',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  syncStatusEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  syncStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  syncStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  syncStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'syncStatus',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  syncStatusStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  syncStatusEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  syncStatusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'syncStatus',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  syncStatusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'syncStatus',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  syncStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  syncStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'syncStatus', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  textEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'text',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  textGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'text',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  textLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'text',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  textBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'text',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  textStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'text',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  textEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'text',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  textContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'text',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  textMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'text',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  textIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'text', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  textIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'text', value: ''),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  xpAwardedEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'xpAwarded', value: value),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  xpAwardedGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'xpAwarded',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  xpAwardedLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'xpAwarded',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterFilterCondition>
  xpAwardedBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'xpAwarded',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension ActivityRecordQueryObject
    on QueryBuilder<ActivityRecord, ActivityRecord, QFilterCondition> {}

extension ActivityRecordQueryLinks
    on QueryBuilder<ActivityRecord, ActivityRecord, QFilterCondition> {}

extension ActivityRecordQuerySortBy
    on QueryBuilder<ActivityRecord, ActivityRecord, QSortBy> {
  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortByActivityId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activityId', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortByActivityIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activityId', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortByEmbeddingHash() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'embeddingHash', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortByEmbeddingHashDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'embeddingHash', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortByEvaluationStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'evaluationStatus', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortByEvaluationStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'evaluationStatus', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortByExplanation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'explanation', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortByExplanationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'explanation', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortByNoveltyScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noveltyScore', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortByNoveltyScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noveltyScore', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortBySemanticCluster() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'semanticCluster', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortBySemanticClusterDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'semanticCluster', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortBySimilarityScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'similarityScore', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortBySimilarityScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'similarityScore', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy> sortByText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'text', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy> sortByTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'text', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy> sortByXpAwarded() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpAwarded', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  sortByXpAwardedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpAwarded', Sort.desc);
    });
  }
}

extension ActivityRecordQuerySortThenBy
    on QueryBuilder<ActivityRecord, ActivityRecord, QSortThenBy> {
  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenByActivityId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activityId', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenByActivityIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activityId', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenByEmbeddingHash() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'embeddingHash', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenByEmbeddingHashDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'embeddingHash', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenByEvaluationStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'evaluationStatus', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenByEvaluationStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'evaluationStatus', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenByExplanation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'explanation', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenByExplanationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'explanation', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenByNoveltyScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noveltyScore', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenByNoveltyScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'noveltyScore', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenBySemanticCluster() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'semanticCluster', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenBySemanticClusterDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'semanticCluster', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenBySimilarityScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'similarityScore', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenBySimilarityScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'similarityScore', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenBySyncStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenBySyncStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'syncStatus', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy> thenByText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'text', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy> thenByTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'text', Sort.desc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy> thenByXpAwarded() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpAwarded', Sort.asc);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QAfterSortBy>
  thenByXpAwardedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'xpAwarded', Sort.desc);
    });
  }
}

extension ActivityRecordQueryWhereDistinct
    on QueryBuilder<ActivityRecord, ActivityRecord, QDistinct> {
  QueryBuilder<ActivityRecord, ActivityRecord, QDistinct> distinctByActivityId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'activityId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QDistinct>
  distinctByEmbeddingHash({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'embeddingHash',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QDistinct>
  distinctByEvaluationStatus({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'evaluationStatus',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QDistinct>
  distinctByExplanation({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'explanation', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QDistinct>
  distinctByNoveltyScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'noveltyScore');
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QDistinct>
  distinctBySemanticCluster({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'semanticCluster',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QDistinct>
  distinctBySimilarityScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'similarityScore');
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QDistinct> distinctBySyncStatus({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'syncStatus', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QDistinct> distinctByText({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'text', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ActivityRecord, ActivityRecord, QDistinct>
  distinctByXpAwarded() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'xpAwarded');
    });
  }
}

extension ActivityRecordQueryProperty
    on QueryBuilder<ActivityRecord, ActivityRecord, QQueryProperty> {
  QueryBuilder<ActivityRecord, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ActivityRecord, String, QQueryOperations> activityIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'activityId');
    });
  }

  QueryBuilder<ActivityRecord, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<ActivityRecord, String, QQueryOperations>
  embeddingHashProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'embeddingHash');
    });
  }

  QueryBuilder<ActivityRecord, String, QQueryOperations>
  evaluationStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'evaluationStatus');
    });
  }

  QueryBuilder<ActivityRecord, String, QQueryOperations> explanationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'explanation');
    });
  }

  QueryBuilder<ActivityRecord, double, QQueryOperations>
  noveltyScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'noveltyScore');
    });
  }

  QueryBuilder<ActivityRecord, String, QQueryOperations>
  semanticClusterProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'semanticCluster');
    });
  }

  QueryBuilder<ActivityRecord, double, QQueryOperations>
  similarityScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'similarityScore');
    });
  }

  QueryBuilder<ActivityRecord, String, QQueryOperations> syncStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'syncStatus');
    });
  }

  QueryBuilder<ActivityRecord, String, QQueryOperations> textProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'text');
    });
  }

  QueryBuilder<ActivityRecord, int, QQueryOperations> xpAwardedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'xpAwarded');
    });
  }
}
