// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_schema.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetExerciseDefinitionCollection on Isar {
  IsarCollection<ExerciseDefinition> get exerciseDefinitions =>
      this.collection();
}

const ExerciseDefinitionSchema = CollectionSchema(
  name: r'ExerciseDefinition',
  id: -244256312337787615,
  properties: {
    r'englishName': PropertySchema(
      id: 0,
      name: r'englishName',
      type: IsarType.string,
    ),
    r'name': PropertySchema(
      id: 1,
      name: r'name',
      type: IsarType.string,
    ),
    r'targetMuscleGroup': PropertySchema(
      id: 2,
      name: r'targetMuscleGroup',
      type: IsarType.string,
    )
  },
  estimateSize: _exerciseDefinitionEstimateSize,
  serialize: _exerciseDefinitionSerialize,
  deserialize: _exerciseDefinitionDeserialize,
  deserializeProp: _exerciseDefinitionDeserializeProp,
  idName: r'id',
  indexes: {
    r'name': IndexSchema(
      id: 879695947855722453,
      name: r'name',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'name',
          type: IndexType.hash,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _exerciseDefinitionGetId,
  getLinks: _exerciseDefinitionGetLinks,
  attach: _exerciseDefinitionAttach,
  version: '3.1.0+1',
);

int _exerciseDefinitionEstimateSize(
  ExerciseDefinition object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.englishName.length * 3;
  bytesCount += 3 + object.name.length * 3;
  bytesCount += 3 + object.targetMuscleGroup.length * 3;
  return bytesCount;
}

void _exerciseDefinitionSerialize(
  ExerciseDefinition object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.englishName);
  writer.writeString(offsets[1], object.name);
  writer.writeString(offsets[2], object.targetMuscleGroup);
}

ExerciseDefinition _exerciseDefinitionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ExerciseDefinition();
  object.englishName = reader.readString(offsets[0]);
  object.id = id;
  object.name = reader.readString(offsets[1]);
  object.targetMuscleGroup = reader.readString(offsets[2]);
  return object;
}

P _exerciseDefinitionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _exerciseDefinitionGetId(ExerciseDefinition object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _exerciseDefinitionGetLinks(
    ExerciseDefinition object) {
  return [];
}

void _exerciseDefinitionAttach(
    IsarCollection<dynamic> col, Id id, ExerciseDefinition object) {
  object.id = id;
}

extension ExerciseDefinitionByIndex on IsarCollection<ExerciseDefinition> {
  Future<ExerciseDefinition?> getByName(String name) {
    return getByIndex(r'name', [name]);
  }

  ExerciseDefinition? getByNameSync(String name) {
    return getByIndexSync(r'name', [name]);
  }

  Future<bool> deleteByName(String name) {
    return deleteByIndex(r'name', [name]);
  }

  bool deleteByNameSync(String name) {
    return deleteByIndexSync(r'name', [name]);
  }

  Future<List<ExerciseDefinition?>> getAllByName(List<String> nameValues) {
    final values = nameValues.map((e) => [e]).toList();
    return getAllByIndex(r'name', values);
  }

  List<ExerciseDefinition?> getAllByNameSync(List<String> nameValues) {
    final values = nameValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'name', values);
  }

  Future<int> deleteAllByName(List<String> nameValues) {
    final values = nameValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'name', values);
  }

  int deleteAllByNameSync(List<String> nameValues) {
    final values = nameValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'name', values);
  }

  Future<Id> putByName(ExerciseDefinition object) {
    return putByIndex(r'name', object);
  }

  Id putByNameSync(ExerciseDefinition object, {bool saveLinks = true}) {
    return putByIndexSync(r'name', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByName(List<ExerciseDefinition> objects) {
    return putAllByIndex(r'name', objects);
  }

  List<Id> putAllByNameSync(List<ExerciseDefinition> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'name', objects, saveLinks: saveLinks);
  }
}

extension ExerciseDefinitionQueryWhereSort
    on QueryBuilder<ExerciseDefinition, ExerciseDefinition, QWhere> {
  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ExerciseDefinitionQueryWhere
    on QueryBuilder<ExerciseDefinition, ExerciseDefinition, QWhereClause> {
  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterWhereClause>
      idNotEqualTo(Id id) {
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

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterWhereClause>
      nameEqualTo(String name) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'name',
        value: [name],
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterWhereClause>
      nameNotEqualTo(String name) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'name',
              lower: [],
              upper: [name],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'name',
              lower: [name],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'name',
              lower: [name],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'name',
              lower: [],
              upper: [name],
              includeUpper: false,
            ));
      }
    });
  }
}

extension ExerciseDefinitionQueryFilter
    on QueryBuilder<ExerciseDefinition, ExerciseDefinition, QFilterCondition> {
  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      englishNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'englishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      englishNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'englishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      englishNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'englishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      englishNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'englishName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      englishNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'englishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      englishNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'englishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      englishNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'englishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      englishNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'englishName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      englishNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'englishName',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      englishNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'englishName',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'name',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      nameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      nameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      targetMuscleGroupEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetMuscleGroup',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      targetMuscleGroupGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'targetMuscleGroup',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      targetMuscleGroupLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'targetMuscleGroup',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      targetMuscleGroupBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'targetMuscleGroup',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      targetMuscleGroupStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'targetMuscleGroup',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      targetMuscleGroupEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'targetMuscleGroup',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      targetMuscleGroupContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'targetMuscleGroup',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      targetMuscleGroupMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'targetMuscleGroup',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      targetMuscleGroupIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetMuscleGroup',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterFilterCondition>
      targetMuscleGroupIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'targetMuscleGroup',
        value: '',
      ));
    });
  }
}

extension ExerciseDefinitionQueryObject
    on QueryBuilder<ExerciseDefinition, ExerciseDefinition, QFilterCondition> {}

extension ExerciseDefinitionQueryLinks
    on QueryBuilder<ExerciseDefinition, ExerciseDefinition, QFilterCondition> {}

extension ExerciseDefinitionQuerySortBy
    on QueryBuilder<ExerciseDefinition, ExerciseDefinition, QSortBy> {
  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      sortByEnglishName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'englishName', Sort.asc);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      sortByEnglishNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'englishName', Sort.desc);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      sortByTargetMuscleGroup() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetMuscleGroup', Sort.asc);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      sortByTargetMuscleGroupDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetMuscleGroup', Sort.desc);
    });
  }
}

extension ExerciseDefinitionQuerySortThenBy
    on QueryBuilder<ExerciseDefinition, ExerciseDefinition, QSortThenBy> {
  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      thenByEnglishName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'englishName', Sort.asc);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      thenByEnglishNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'englishName', Sort.desc);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      thenByTargetMuscleGroup() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetMuscleGroup', Sort.asc);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QAfterSortBy>
      thenByTargetMuscleGroupDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetMuscleGroup', Sort.desc);
    });
  }
}

extension ExerciseDefinitionQueryWhereDistinct
    on QueryBuilder<ExerciseDefinition, ExerciseDefinition, QDistinct> {
  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QDistinct>
      distinctByEnglishName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'englishName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QDistinct>
      distinctByName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ExerciseDefinition, ExerciseDefinition, QDistinct>
      distinctByTargetMuscleGroup({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetMuscleGroup',
          caseSensitive: caseSensitive);
    });
  }
}

extension ExerciseDefinitionQueryProperty
    on QueryBuilder<ExerciseDefinition, ExerciseDefinition, QQueryProperty> {
  QueryBuilder<ExerciseDefinition, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ExerciseDefinition, String, QQueryOperations>
      englishNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'englishName');
    });
  }

  QueryBuilder<ExerciseDefinition, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<ExerciseDefinition, String, QQueryOperations>
      targetMuscleGroupProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetMuscleGroup');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetRoutineTemplateCollection on Isar {
  IsarCollection<RoutineTemplate> get routineTemplates => this.collection();
}

const RoutineTemplateSchema = CollectionSchema(
  name: r'RoutineTemplate',
  id: -4240360092458736979,
  properties: {
    r'cycleIndex': PropertySchema(
      id: 0,
      name: r'cycleIndex',
      type: IsarType.long,
    ),
    r'exerciseIds': PropertySchema(
      id: 1,
      name: r'exerciseIds',
      type: IsarType.longList,
    ),
    r'exerciseSetCounts': PropertySchema(
      id: 2,
      name: r'exerciseSetCounts',
      type: IsarType.longList,
    ),
    r'exerciseSetsToFailure': PropertySchema(
      id: 3,
      name: r'exerciseSetsToFailure',
      type: IsarType.boolList,
    ),
    r'routineName': PropertySchema(
      id: 4,
      name: r'routineName',
      type: IsarType.string,
    )
  },
  estimateSize: _routineTemplateEstimateSize,
  serialize: _routineTemplateSerialize,
  deserialize: _routineTemplateDeserialize,
  deserializeProp: _routineTemplateDeserializeProp,
  idName: r'id',
  indexes: {
    r'routineName': IndexSchema(
      id: -5201017639938614206,
      name: r'routineName',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'routineName',
          type: IndexType.hash,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _routineTemplateGetId,
  getLinks: _routineTemplateGetLinks,
  attach: _routineTemplateAttach,
  version: '3.1.0+1',
);

int _routineTemplateEstimateSize(
  RoutineTemplate object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.exerciseIds.length * 8;
  bytesCount += 3 + object.exerciseSetCounts.length * 8;
  bytesCount += 3 + object.exerciseSetsToFailure.length;
  bytesCount += 3 + object.routineName.length * 3;
  return bytesCount;
}

void _routineTemplateSerialize(
  RoutineTemplate object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.cycleIndex);
  writer.writeLongList(offsets[1], object.exerciseIds);
  writer.writeLongList(offsets[2], object.exerciseSetCounts);
  writer.writeBoolList(offsets[3], object.exerciseSetsToFailure);
  writer.writeString(offsets[4], object.routineName);
}

RoutineTemplate _routineTemplateDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = RoutineTemplate();
  object.cycleIndex = reader.readLong(offsets[0]);
  object.exerciseIds = reader.readLongList(offsets[1]) ?? [];
  object.exerciseSetCounts = reader.readLongList(offsets[2]) ?? [];
  object.exerciseSetsToFailure = reader.readBoolList(offsets[3]) ?? [];
  object.id = id;
  object.routineName = reader.readString(offsets[4]);
  return object;
}

P _routineTemplateDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLongList(offset) ?? []) as P;
    case 2:
      return (reader.readLongList(offset) ?? []) as P;
    case 3:
      return (reader.readBoolList(offset) ?? []) as P;
    case 4:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _routineTemplateGetId(RoutineTemplate object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _routineTemplateGetLinks(RoutineTemplate object) {
  return [];
}

void _routineTemplateAttach(
    IsarCollection<dynamic> col, Id id, RoutineTemplate object) {
  object.id = id;
}

extension RoutineTemplateByIndex on IsarCollection<RoutineTemplate> {
  Future<RoutineTemplate?> getByRoutineName(String routineName) {
    return getByIndex(r'routineName', [routineName]);
  }

  RoutineTemplate? getByRoutineNameSync(String routineName) {
    return getByIndexSync(r'routineName', [routineName]);
  }

  Future<bool> deleteByRoutineName(String routineName) {
    return deleteByIndex(r'routineName', [routineName]);
  }

  bool deleteByRoutineNameSync(String routineName) {
    return deleteByIndexSync(r'routineName', [routineName]);
  }

  Future<List<RoutineTemplate?>> getAllByRoutineName(
      List<String> routineNameValues) {
    final values = routineNameValues.map((e) => [e]).toList();
    return getAllByIndex(r'routineName', values);
  }

  List<RoutineTemplate?> getAllByRoutineNameSync(
      List<String> routineNameValues) {
    final values = routineNameValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'routineName', values);
  }

  Future<int> deleteAllByRoutineName(List<String> routineNameValues) {
    final values = routineNameValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'routineName', values);
  }

  int deleteAllByRoutineNameSync(List<String> routineNameValues) {
    final values = routineNameValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'routineName', values);
  }

  Future<Id> putByRoutineName(RoutineTemplate object) {
    return putByIndex(r'routineName', object);
  }

  Id putByRoutineNameSync(RoutineTemplate object, {bool saveLinks = true}) {
    return putByIndexSync(r'routineName', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByRoutineName(List<RoutineTemplate> objects) {
    return putAllByIndex(r'routineName', objects);
  }

  List<Id> putAllByRoutineNameSync(List<RoutineTemplate> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'routineName', objects, saveLinks: saveLinks);
  }
}

extension RoutineTemplateQueryWhereSort
    on QueryBuilder<RoutineTemplate, RoutineTemplate, QWhere> {
  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension RoutineTemplateQueryWhere
    on QueryBuilder<RoutineTemplate, RoutineTemplate, QWhereClause> {
  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterWhereClause>
      idNotEqualTo(Id id) {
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

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterWhereClause>
      routineNameEqualTo(String routineName) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'routineName',
        value: [routineName],
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterWhereClause>
      routineNameNotEqualTo(String routineName) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'routineName',
              lower: [],
              upper: [routineName],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'routineName',
              lower: [routineName],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'routineName',
              lower: [routineName],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'routineName',
              lower: [],
              upper: [routineName],
              includeUpper: false,
            ));
      }
    });
  }
}

extension RoutineTemplateQueryFilter
    on QueryBuilder<RoutineTemplate, RoutineTemplate, QFilterCondition> {
  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      cycleIndexEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cycleIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      cycleIndexGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cycleIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      cycleIndexLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cycleIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      cycleIndexBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cycleIndex',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseIdsElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'exerciseIds',
        value: value,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseIdsElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'exerciseIds',
        value: value,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseIdsElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'exerciseIds',
        value: value,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseIdsElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'exerciseIds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseIdsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseIds',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseIdsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseIds',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseIdsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseIds',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseIdsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseIds',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseIdsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseIds',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseIdsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseIds',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetCountsElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'exerciseSetCounts',
        value: value,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetCountsElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'exerciseSetCounts',
        value: value,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetCountsElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'exerciseSetCounts',
        value: value,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetCountsElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'exerciseSetCounts',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetCountsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseSetCounts',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetCountsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseSetCounts',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetCountsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseSetCounts',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetCountsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseSetCounts',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetCountsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseSetCounts',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetCountsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseSetCounts',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetsToFailureElementEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'exerciseSetsToFailure',
        value: value,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetsToFailureLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseSetsToFailure',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetsToFailureIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseSetsToFailure',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetsToFailureIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseSetsToFailure',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetsToFailureLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseSetsToFailure',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetsToFailureLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseSetsToFailure',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      exerciseSetsToFailureLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exerciseSetsToFailure',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      routineNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'routineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      routineNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'routineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      routineNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'routineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      routineNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'routineName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      routineNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'routineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      routineNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'routineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      routineNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'routineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      routineNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'routineName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      routineNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'routineName',
        value: '',
      ));
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterFilterCondition>
      routineNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'routineName',
        value: '',
      ));
    });
  }
}

extension RoutineTemplateQueryObject
    on QueryBuilder<RoutineTemplate, RoutineTemplate, QFilterCondition> {}

extension RoutineTemplateQueryLinks
    on QueryBuilder<RoutineTemplate, RoutineTemplate, QFilterCondition> {}

extension RoutineTemplateQuerySortBy
    on QueryBuilder<RoutineTemplate, RoutineTemplate, QSortBy> {
  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterSortBy>
      sortByCycleIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cycleIndex', Sort.asc);
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterSortBy>
      sortByCycleIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cycleIndex', Sort.desc);
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterSortBy>
      sortByRoutineName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'routineName', Sort.asc);
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterSortBy>
      sortByRoutineNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'routineName', Sort.desc);
    });
  }
}

extension RoutineTemplateQuerySortThenBy
    on QueryBuilder<RoutineTemplate, RoutineTemplate, QSortThenBy> {
  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterSortBy>
      thenByCycleIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cycleIndex', Sort.asc);
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterSortBy>
      thenByCycleIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cycleIndex', Sort.desc);
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterSortBy>
      thenByRoutineName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'routineName', Sort.asc);
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QAfterSortBy>
      thenByRoutineNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'routineName', Sort.desc);
    });
  }
}

extension RoutineTemplateQueryWhereDistinct
    on QueryBuilder<RoutineTemplate, RoutineTemplate, QDistinct> {
  QueryBuilder<RoutineTemplate, RoutineTemplate, QDistinct>
      distinctByCycleIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cycleIndex');
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QDistinct>
      distinctByExerciseIds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'exerciseIds');
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QDistinct>
      distinctByExerciseSetCounts() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'exerciseSetCounts');
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QDistinct>
      distinctByExerciseSetsToFailure() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'exerciseSetsToFailure');
    });
  }

  QueryBuilder<RoutineTemplate, RoutineTemplate, QDistinct>
      distinctByRoutineName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'routineName', caseSensitive: caseSensitive);
    });
  }
}

extension RoutineTemplateQueryProperty
    on QueryBuilder<RoutineTemplate, RoutineTemplate, QQueryProperty> {
  QueryBuilder<RoutineTemplate, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<RoutineTemplate, int, QQueryOperations> cycleIndexProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cycleIndex');
    });
  }

  QueryBuilder<RoutineTemplate, List<int>, QQueryOperations>
      exerciseIdsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'exerciseIds');
    });
  }

  QueryBuilder<RoutineTemplate, List<int>, QQueryOperations>
      exerciseSetCountsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'exerciseSetCounts');
    });
  }

  QueryBuilder<RoutineTemplate, List<bool>, QQueryOperations>
      exerciseSetsToFailureProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'exerciseSetsToFailure');
    });
  }

  QueryBuilder<RoutineTemplate, String, QQueryOperations>
      routineNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'routineName');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetWorkoutSessionLogCollection on Isar {
  IsarCollection<WorkoutSessionLog> get workoutSessionLogs => this.collection();
}

const WorkoutSessionLogSchema = CollectionSchema(
  name: r'WorkoutSessionLog',
  id: -3205852374654219506,
  properties: {
    r'cycleIndex': PropertySchema(
      id: 0,
      name: r'cycleIndex',
      type: IsarType.long,
    ),
    r'executedRoutineName': PropertySchema(
      id: 1,
      name: r'executedRoutineName',
      type: IsarType.string,
    ),
    r'exercises': PropertySchema(
      id: 2,
      name: r'exercises',
      type: IsarType.objectList,
      target: r'ExerciseLog',
    ),
    r'timestamp': PropertySchema(
      id: 3,
      name: r'timestamp',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _workoutSessionLogEstimateSize,
  serialize: _workoutSessionLogSerialize,
  deserialize: _workoutSessionLogDeserialize,
  deserializeProp: _workoutSessionLogDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {
    r'ExerciseLog': ExerciseLogSchema,
    r'WorkoutSetLog': WorkoutSetLogSchema
  },
  getId: _workoutSessionLogGetId,
  getLinks: _workoutSessionLogGetLinks,
  attach: _workoutSessionLogAttach,
  version: '3.1.0+1',
);

int _workoutSessionLogEstimateSize(
  WorkoutSessionLog object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.executedRoutineName.length * 3;
  bytesCount += 3 + object.exercises.length * 3;
  {
    final offsets = allOffsets[ExerciseLog]!;
    for (var i = 0; i < object.exercises.length; i++) {
      final value = object.exercises[i];
      bytesCount += ExerciseLogSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  return bytesCount;
}

void _workoutSessionLogSerialize(
  WorkoutSessionLog object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.cycleIndex);
  writer.writeString(offsets[1], object.executedRoutineName);
  writer.writeObjectList<ExerciseLog>(
    offsets[2],
    allOffsets,
    ExerciseLogSchema.serialize,
    object.exercises,
  );
  writer.writeDateTime(offsets[3], object.timestamp);
}

WorkoutSessionLog _workoutSessionLogDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WorkoutSessionLog();
  object.cycleIndex = reader.readLong(offsets[0]);
  object.executedRoutineName = reader.readString(offsets[1]);
  object.exercises = reader.readObjectList<ExerciseLog>(
        offsets[2],
        ExerciseLogSchema.deserialize,
        allOffsets,
        ExerciseLog(),
      ) ??
      [];
  object.id = id;
  object.timestamp = reader.readDateTime(offsets[3]);
  return object;
}

P _workoutSessionLogDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readObjectList<ExerciseLog>(
            offset,
            ExerciseLogSchema.deserialize,
            allOffsets,
            ExerciseLog(),
          ) ??
          []) as P;
    case 3:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _workoutSessionLogGetId(WorkoutSessionLog object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _workoutSessionLogGetLinks(
    WorkoutSessionLog object) {
  return [];
}

void _workoutSessionLogAttach(
    IsarCollection<dynamic> col, Id id, WorkoutSessionLog object) {
  object.id = id;
}

extension WorkoutSessionLogQueryWhereSort
    on QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QWhere> {
  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension WorkoutSessionLogQueryWhere
    on QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QWhereClause> {
  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterWhereClause>
      idNotEqualTo(Id id) {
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

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension WorkoutSessionLogQueryFilter
    on QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QFilterCondition> {
  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      cycleIndexEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cycleIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      cycleIndexGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cycleIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      cycleIndexLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cycleIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      cycleIndexBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cycleIndex',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      executedRoutineNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'executedRoutineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      executedRoutineNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'executedRoutineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      executedRoutineNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'executedRoutineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      executedRoutineNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'executedRoutineName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      executedRoutineNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'executedRoutineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      executedRoutineNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'executedRoutineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      executedRoutineNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'executedRoutineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      executedRoutineNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'executedRoutineName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      executedRoutineNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'executedRoutineName',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      executedRoutineNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'executedRoutineName',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      exercisesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exercises',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      exercisesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exercises',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      exercisesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exercises',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      exercisesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exercises',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      exercisesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exercises',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      exercisesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exercises',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      timestampEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      timestampGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      timestampLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      timestampBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'timestamp',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension WorkoutSessionLogQueryObject
    on QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QFilterCondition> {
  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterFilterCondition>
      exercisesElement(FilterQuery<ExerciseLog> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'exercises');
    });
  }
}

extension WorkoutSessionLogQueryLinks
    on QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QFilterCondition> {}

extension WorkoutSessionLogQuerySortBy
    on QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QSortBy> {
  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy>
      sortByCycleIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cycleIndex', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy>
      sortByCycleIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cycleIndex', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy>
      sortByExecutedRoutineName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'executedRoutineName', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy>
      sortByExecutedRoutineNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'executedRoutineName', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy>
      sortByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy>
      sortByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }
}

extension WorkoutSessionLogQuerySortThenBy
    on QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QSortThenBy> {
  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy>
      thenByCycleIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cycleIndex', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy>
      thenByCycleIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cycleIndex', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy>
      thenByExecutedRoutineName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'executedRoutineName', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy>
      thenByExecutedRoutineNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'executedRoutineName', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy>
      thenByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QAfterSortBy>
      thenByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }
}

extension WorkoutSessionLogQueryWhereDistinct
    on QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QDistinct> {
  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QDistinct>
      distinctByCycleIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cycleIndex');
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QDistinct>
      distinctByExecutedRoutineName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'executedRoutineName',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QDistinct>
      distinctByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'timestamp');
    });
  }
}

extension WorkoutSessionLogQueryProperty
    on QueryBuilder<WorkoutSessionLog, WorkoutSessionLog, QQueryProperty> {
  QueryBuilder<WorkoutSessionLog, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<WorkoutSessionLog, int, QQueryOperations> cycleIndexProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cycleIndex');
    });
  }

  QueryBuilder<WorkoutSessionLog, String, QQueryOperations>
      executedRoutineNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'executedRoutineName');
    });
  }

  QueryBuilder<WorkoutSessionLog, List<ExerciseLog>, QQueryOperations>
      exercisesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'exercises');
    });
  }

  QueryBuilder<WorkoutSessionLog, DateTime, QQueryOperations>
      timestampProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timestamp');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetActiveWorkoutDraftCollection on Isar {
  IsarCollection<ActiveWorkoutDraft> get activeWorkoutDrafts =>
      this.collection();
}

const ActiveWorkoutDraftSchema = CollectionSchema(
  name: r'ActiveWorkoutDraft',
  id: 7763619318238403177,
  properties: {
    r'cardioCalories': PropertySchema(
      id: 0,
      name: r'cardioCalories',
      type: IsarType.long,
    ),
    r'cardioDistanceKm': PropertySchema(
      id: 1,
      name: r'cardioDistanceKm',
      type: IsarType.double,
    ),
    r'cardioDurationMinutes': PropertySchema(
      id: 2,
      name: r'cardioDurationMinutes',
      type: IsarType.long,
    ),
    r'cardioNotes': PropertySchema(
      id: 3,
      name: r'cardioNotes',
      type: IsarType.string,
    ),
    r'editingSessionId': PropertySchema(
      id: 4,
      name: r'editingSessionId',
      type: IsarType.long,
    ),
    r'routineName': PropertySchema(
      id: 5,
      name: r'routineName',
      type: IsarType.string,
    ),
    r'sets': PropertySchema(
      id: 6,
      name: r'sets',
      type: IsarType.objectList,
      target: r'ActiveWorkoutSetDraft',
    ),
    r'updatedAt': PropertySchema(
      id: 7,
      name: r'updatedAt',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _activeWorkoutDraftEstimateSize,
  serialize: _activeWorkoutDraftSerialize,
  deserialize: _activeWorkoutDraftDeserialize,
  deserializeProp: _activeWorkoutDraftDeserializeProp,
  idName: r'id',
  indexes: {
    r'routineName': IndexSchema(
      id: -5201017639938614206,
      name: r'routineName',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'routineName',
          type: IndexType.hash,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {r'ActiveWorkoutSetDraft': ActiveWorkoutSetDraftSchema},
  getId: _activeWorkoutDraftGetId,
  getLinks: _activeWorkoutDraftGetLinks,
  attach: _activeWorkoutDraftAttach,
  version: '3.1.0+1',
);

int _activeWorkoutDraftEstimateSize(
  ActiveWorkoutDraft object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.cardioNotes.length * 3;
  bytesCount += 3 + object.routineName.length * 3;
  bytesCount += 3 + object.sets.length * 3;
  {
    final offsets = allOffsets[ActiveWorkoutSetDraft]!;
    for (var i = 0; i < object.sets.length; i++) {
      final value = object.sets[i];
      bytesCount +=
          ActiveWorkoutSetDraftSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  return bytesCount;
}

void _activeWorkoutDraftSerialize(
  ActiveWorkoutDraft object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.cardioCalories);
  writer.writeDouble(offsets[1], object.cardioDistanceKm);
  writer.writeLong(offsets[2], object.cardioDurationMinutes);
  writer.writeString(offsets[3], object.cardioNotes);
  writer.writeLong(offsets[4], object.editingSessionId);
  writer.writeString(offsets[5], object.routineName);
  writer.writeObjectList<ActiveWorkoutSetDraft>(
    offsets[6],
    allOffsets,
    ActiveWorkoutSetDraftSchema.serialize,
    object.sets,
  );
  writer.writeDateTime(offsets[7], object.updatedAt);
}

ActiveWorkoutDraft _activeWorkoutDraftDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ActiveWorkoutDraft();
  object.cardioCalories = reader.readLongOrNull(offsets[0]);
  object.cardioDistanceKm = reader.readDoubleOrNull(offsets[1]);
  object.cardioDurationMinutes = reader.readLongOrNull(offsets[2]);
  object.cardioNotes = reader.readString(offsets[3]);
  object.editingSessionId = reader.readLongOrNull(offsets[4]);
  object.id = id;
  object.routineName = reader.readString(offsets[5]);
  object.sets = reader.readObjectList<ActiveWorkoutSetDraft>(
        offsets[6],
        ActiveWorkoutSetDraftSchema.deserialize,
        allOffsets,
        ActiveWorkoutSetDraft(),
      ) ??
      [];
  object.updatedAt = reader.readDateTime(offsets[7]);
  return object;
}

P _activeWorkoutDraftDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongOrNull(offset)) as P;
    case 1:
      return (reader.readDoubleOrNull(offset)) as P;
    case 2:
      return (reader.readLongOrNull(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readLongOrNull(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readObjectList<ActiveWorkoutSetDraft>(
            offset,
            ActiveWorkoutSetDraftSchema.deserialize,
            allOffsets,
            ActiveWorkoutSetDraft(),
          ) ??
          []) as P;
    case 7:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _activeWorkoutDraftGetId(ActiveWorkoutDraft object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _activeWorkoutDraftGetLinks(
    ActiveWorkoutDraft object) {
  return [];
}

void _activeWorkoutDraftAttach(
    IsarCollection<dynamic> col, Id id, ActiveWorkoutDraft object) {
  object.id = id;
}

extension ActiveWorkoutDraftByIndex on IsarCollection<ActiveWorkoutDraft> {
  Future<ActiveWorkoutDraft?> getByRoutineName(String routineName) {
    return getByIndex(r'routineName', [routineName]);
  }

  ActiveWorkoutDraft? getByRoutineNameSync(String routineName) {
    return getByIndexSync(r'routineName', [routineName]);
  }

  Future<bool> deleteByRoutineName(String routineName) {
    return deleteByIndex(r'routineName', [routineName]);
  }

  bool deleteByRoutineNameSync(String routineName) {
    return deleteByIndexSync(r'routineName', [routineName]);
  }

  Future<List<ActiveWorkoutDraft?>> getAllByRoutineName(
      List<String> routineNameValues) {
    final values = routineNameValues.map((e) => [e]).toList();
    return getAllByIndex(r'routineName', values);
  }

  List<ActiveWorkoutDraft?> getAllByRoutineNameSync(
      List<String> routineNameValues) {
    final values = routineNameValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'routineName', values);
  }

  Future<int> deleteAllByRoutineName(List<String> routineNameValues) {
    final values = routineNameValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'routineName', values);
  }

  int deleteAllByRoutineNameSync(List<String> routineNameValues) {
    final values = routineNameValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'routineName', values);
  }

  Future<Id> putByRoutineName(ActiveWorkoutDraft object) {
    return putByIndex(r'routineName', object);
  }

  Id putByRoutineNameSync(ActiveWorkoutDraft object, {bool saveLinks = true}) {
    return putByIndexSync(r'routineName', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByRoutineName(List<ActiveWorkoutDraft> objects) {
    return putAllByIndex(r'routineName', objects);
  }

  List<Id> putAllByRoutineNameSync(List<ActiveWorkoutDraft> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'routineName', objects, saveLinks: saveLinks);
  }
}

extension ActiveWorkoutDraftQueryWhereSort
    on QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QWhere> {
  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ActiveWorkoutDraftQueryWhere
    on QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QWhereClause> {
  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterWhereClause>
      idNotEqualTo(Id id) {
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

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterWhereClause>
      routineNameEqualTo(String routineName) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'routineName',
        value: [routineName],
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterWhereClause>
      routineNameNotEqualTo(String routineName) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'routineName',
              lower: [],
              upper: [routineName],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'routineName',
              lower: [routineName],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'routineName',
              lower: [routineName],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'routineName',
              lower: [],
              upper: [routineName],
              includeUpper: false,
            ));
      }
    });
  }
}

extension ActiveWorkoutDraftQueryFilter
    on QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QFilterCondition> {
  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioCaloriesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'cardioCalories',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioCaloriesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'cardioCalories',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioCaloriesEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cardioCalories',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioCaloriesGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cardioCalories',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioCaloriesLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cardioCalories',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioCaloriesBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cardioCalories',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioDistanceKmIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'cardioDistanceKm',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioDistanceKmIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'cardioDistanceKm',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioDistanceKmEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cardioDistanceKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioDistanceKmGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cardioDistanceKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioDistanceKmLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cardioDistanceKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioDistanceKmBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cardioDistanceKm',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioDurationMinutesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'cardioDurationMinutes',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioDurationMinutesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'cardioDurationMinutes',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioDurationMinutesEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cardioDurationMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioDurationMinutesGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cardioDurationMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioDurationMinutesLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cardioDurationMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioDurationMinutesBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cardioDurationMinutes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioNotesEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cardioNotes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioNotesGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cardioNotes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioNotesLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cardioNotes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioNotesBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cardioNotes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioNotesStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'cardioNotes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioNotesEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'cardioNotes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioNotesContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'cardioNotes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioNotesMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'cardioNotes',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioNotesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cardioNotes',
        value: '',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      cardioNotesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'cardioNotes',
        value: '',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      editingSessionIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'editingSessionId',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      editingSessionIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'editingSessionId',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      editingSessionIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'editingSessionId',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      editingSessionIdGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'editingSessionId',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      editingSessionIdLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'editingSessionId',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      editingSessionIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'editingSessionId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      routineNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'routineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      routineNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'routineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      routineNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'routineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      routineNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'routineName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      routineNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'routineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      routineNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'routineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      routineNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'routineName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      routineNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'routineName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      routineNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'routineName',
        value: '',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      routineNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'routineName',
        value: '',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      setsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sets',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      setsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sets',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      setsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sets',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      setsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sets',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      setsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sets',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      setsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sets',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      updatedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      updatedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'updatedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension ActiveWorkoutDraftQueryObject
    on QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QFilterCondition> {
  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterFilterCondition>
      setsElement(FilterQuery<ActiveWorkoutSetDraft> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'sets');
    });
  }
}

extension ActiveWorkoutDraftQueryLinks
    on QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QFilterCondition> {}

extension ActiveWorkoutDraftQuerySortBy
    on QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QSortBy> {
  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByCardioCalories() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioCalories', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByCardioCaloriesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioCalories', Sort.desc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByCardioDistanceKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioDistanceKm', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByCardioDistanceKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioDistanceKm', Sort.desc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByCardioDurationMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioDurationMinutes', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByCardioDurationMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioDurationMinutes', Sort.desc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByCardioNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioNotes', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByCardioNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioNotes', Sort.desc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByEditingSessionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'editingSessionId', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByEditingSessionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'editingSessionId', Sort.desc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByRoutineName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'routineName', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByRoutineNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'routineName', Sort.desc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension ActiveWorkoutDraftQuerySortThenBy
    on QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QSortThenBy> {
  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByCardioCalories() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioCalories', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByCardioCaloriesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioCalories', Sort.desc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByCardioDistanceKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioDistanceKm', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByCardioDistanceKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioDistanceKm', Sort.desc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByCardioDurationMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioDurationMinutes', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByCardioDurationMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioDurationMinutes', Sort.desc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByCardioNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioNotes', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByCardioNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cardioNotes', Sort.desc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByEditingSessionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'editingSessionId', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByEditingSessionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'editingSessionId', Sort.desc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByRoutineName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'routineName', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByRoutineNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'routineName', Sort.desc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QAfterSortBy>
      thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension ActiveWorkoutDraftQueryWhereDistinct
    on QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QDistinct> {
  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QDistinct>
      distinctByCardioCalories() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cardioCalories');
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QDistinct>
      distinctByCardioDistanceKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cardioDistanceKm');
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QDistinct>
      distinctByCardioDurationMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cardioDurationMinutes');
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QDistinct>
      distinctByCardioNotes({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cardioNotes', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QDistinct>
      distinctByEditingSessionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'editingSessionId');
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QDistinct>
      distinctByRoutineName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'routineName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QDistinct>
      distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension ActiveWorkoutDraftQueryProperty
    on QueryBuilder<ActiveWorkoutDraft, ActiveWorkoutDraft, QQueryProperty> {
  QueryBuilder<ActiveWorkoutDraft, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ActiveWorkoutDraft, int?, QQueryOperations>
      cardioCaloriesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cardioCalories');
    });
  }

  QueryBuilder<ActiveWorkoutDraft, double?, QQueryOperations>
      cardioDistanceKmProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cardioDistanceKm');
    });
  }

  QueryBuilder<ActiveWorkoutDraft, int?, QQueryOperations>
      cardioDurationMinutesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cardioDurationMinutes');
    });
  }

  QueryBuilder<ActiveWorkoutDraft, String, QQueryOperations>
      cardioNotesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cardioNotes');
    });
  }

  QueryBuilder<ActiveWorkoutDraft, int?, QQueryOperations>
      editingSessionIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'editingSessionId');
    });
  }

  QueryBuilder<ActiveWorkoutDraft, String, QQueryOperations>
      routineNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'routineName');
    });
  }

  QueryBuilder<ActiveWorkoutDraft, List<ActiveWorkoutSetDraft>,
      QQueryOperations> setsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sets');
    });
  }

  QueryBuilder<ActiveWorkoutDraft, DateTime, QQueryOperations>
      updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const ExerciseLogSchema = Schema(
  name: r'ExerciseLog',
  id: 6307021889001100190,
  properties: {
    r'calories': PropertySchema(
      id: 0,
      name: r'calories',
      type: IsarType.long,
    ),
    r'distanceKm': PropertySchema(
      id: 1,
      name: r'distanceKm',
      type: IsarType.double,
    ),
    r'durationMinutes': PropertySchema(
      id: 2,
      name: r'durationMinutes',
      type: IsarType.long,
    ),
    r'englishName': PropertySchema(
      id: 3,
      name: r'englishName',
      type: IsarType.string,
    ),
    r'exerciseName': PropertySchema(
      id: 4,
      name: r'exerciseName',
      type: IsarType.string,
    ),
    r'notes': PropertySchema(
      id: 5,
      name: r'notes',
      type: IsarType.string,
    ),
    r'sets': PropertySchema(
      id: 6,
      name: r'sets',
      type: IsarType.objectList,
      target: r'WorkoutSetLog',
    ),
    r'targetMuscleGroup': PropertySchema(
      id: 7,
      name: r'targetMuscleGroup',
      type: IsarType.string,
    )
  },
  estimateSize: _exerciseLogEstimateSize,
  serialize: _exerciseLogSerialize,
  deserialize: _exerciseLogDeserialize,
  deserializeProp: _exerciseLogDeserializeProp,
);

int _exerciseLogEstimateSize(
  ExerciseLog object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.englishName.length * 3;
  bytesCount += 3 + object.exerciseName.length * 3;
  bytesCount += 3 + object.notes.length * 3;
  bytesCount += 3 + object.sets.length * 3;
  {
    final offsets = allOffsets[WorkoutSetLog]!;
    for (var i = 0; i < object.sets.length; i++) {
      final value = object.sets[i];
      bytesCount +=
          WorkoutSetLogSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.targetMuscleGroup.length * 3;
  return bytesCount;
}

void _exerciseLogSerialize(
  ExerciseLog object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.calories);
  writer.writeDouble(offsets[1], object.distanceKm);
  writer.writeLong(offsets[2], object.durationMinutes);
  writer.writeString(offsets[3], object.englishName);
  writer.writeString(offsets[4], object.exerciseName);
  writer.writeString(offsets[5], object.notes);
  writer.writeObjectList<WorkoutSetLog>(
    offsets[6],
    allOffsets,
    WorkoutSetLogSchema.serialize,
    object.sets,
  );
  writer.writeString(offsets[7], object.targetMuscleGroup);
}

ExerciseLog _exerciseLogDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ExerciseLog();
  object.calories = reader.readLongOrNull(offsets[0]);
  object.distanceKm = reader.readDoubleOrNull(offsets[1]);
  object.durationMinutes = reader.readLongOrNull(offsets[2]);
  object.englishName = reader.readString(offsets[3]);
  object.exerciseName = reader.readString(offsets[4]);
  object.notes = reader.readString(offsets[5]);
  object.sets = reader.readObjectList<WorkoutSetLog>(
        offsets[6],
        WorkoutSetLogSchema.deserialize,
        allOffsets,
        WorkoutSetLog(),
      ) ??
      [];
  object.targetMuscleGroup = reader.readString(offsets[7]);
  return object;
}

P _exerciseLogDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongOrNull(offset)) as P;
    case 1:
      return (reader.readDoubleOrNull(offset)) as P;
    case 2:
      return (reader.readLongOrNull(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readObjectList<WorkoutSetLog>(
            offset,
            WorkoutSetLogSchema.deserialize,
            allOffsets,
            WorkoutSetLog(),
          ) ??
          []) as P;
    case 7:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension ExerciseLogQueryFilter
    on QueryBuilder<ExerciseLog, ExerciseLog, QFilterCondition> {
  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      caloriesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'calories',
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      caloriesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'calories',
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition> caloriesEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'calories',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      caloriesGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'calories',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      caloriesLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'calories',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition> caloriesBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'calories',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      distanceKmIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'distanceKm',
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      distanceKmIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'distanceKm',
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      distanceKmEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'distanceKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      distanceKmGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'distanceKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      distanceKmLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'distanceKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      distanceKmBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'distanceKm',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      durationMinutesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'durationMinutes',
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      durationMinutesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'durationMinutes',
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      durationMinutesEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'durationMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      durationMinutesGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'durationMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      durationMinutesLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'durationMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      durationMinutesBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'durationMinutes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      englishNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'englishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      englishNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'englishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      englishNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'englishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      englishNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'englishName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      englishNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'englishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      englishNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'englishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      englishNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'englishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      englishNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'englishName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      englishNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'englishName',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      englishNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'englishName',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      exerciseNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'exerciseName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      exerciseNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'exerciseName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      exerciseNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'exerciseName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      exerciseNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'exerciseName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      exerciseNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'exerciseName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      exerciseNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'exerciseName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      exerciseNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'exerciseName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      exerciseNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'exerciseName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      exerciseNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'exerciseName',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      exerciseNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'exerciseName',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition> notesEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      notesGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition> notesLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition> notesBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'notes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition> notesStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition> notesEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition> notesContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition> notesMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'notes',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition> notesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      notesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      setsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sets',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition> setsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sets',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      setsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sets',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      setsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sets',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      setsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sets',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      setsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'sets',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      targetMuscleGroupEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetMuscleGroup',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      targetMuscleGroupGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'targetMuscleGroup',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      targetMuscleGroupLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'targetMuscleGroup',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      targetMuscleGroupBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'targetMuscleGroup',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      targetMuscleGroupStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'targetMuscleGroup',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      targetMuscleGroupEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'targetMuscleGroup',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      targetMuscleGroupContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'targetMuscleGroup',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      targetMuscleGroupMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'targetMuscleGroup',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      targetMuscleGroupIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetMuscleGroup',
        value: '',
      ));
    });
  }

  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition>
      targetMuscleGroupIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'targetMuscleGroup',
        value: '',
      ));
    });
  }
}

extension ExerciseLogQueryObject
    on QueryBuilder<ExerciseLog, ExerciseLog, QFilterCondition> {
  QueryBuilder<ExerciseLog, ExerciseLog, QAfterFilterCondition> setsElement(
      FilterQuery<WorkoutSetLog> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'sets');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const ActiveWorkoutSetDraftSchema = Schema(
  name: r'ActiveWorkoutSetDraft',
  id: 2701956020205657796,
  properties: {
    r'exerciseIndex': PropertySchema(
      id: 0,
      name: r'exerciseIndex',
      type: IsarType.long,
    ),
    r'isCompleted': PropertySchema(
      id: 1,
      name: r'isCompleted',
      type: IsarType.bool,
    ),
    r'reps': PropertySchema(
      id: 2,
      name: r'reps',
      type: IsarType.long,
    ),
    r'setNumber': PropertySchema(
      id: 3,
      name: r'setNumber',
      type: IsarType.long,
    ),
    r'weightKg': PropertySchema(
      id: 4,
      name: r'weightKg',
      type: IsarType.double,
    ),
    r'weightUnit': PropertySchema(
      id: 5,
      name: r'weightUnit',
      type: IsarType.string,
    )
  },
  estimateSize: _activeWorkoutSetDraftEstimateSize,
  serialize: _activeWorkoutSetDraftSerialize,
  deserialize: _activeWorkoutSetDraftDeserialize,
  deserializeProp: _activeWorkoutSetDraftDeserializeProp,
);

int _activeWorkoutSetDraftEstimateSize(
  ActiveWorkoutSetDraft object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.weightUnit.length * 3;
  return bytesCount;
}

void _activeWorkoutSetDraftSerialize(
  ActiveWorkoutSetDraft object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.exerciseIndex);
  writer.writeBool(offsets[1], object.isCompleted);
  writer.writeLong(offsets[2], object.reps);
  writer.writeLong(offsets[3], object.setNumber);
  writer.writeDouble(offsets[4], object.weightKg);
  writer.writeString(offsets[5], object.weightUnit);
}

ActiveWorkoutSetDraft _activeWorkoutSetDraftDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ActiveWorkoutSetDraft();
  object.exerciseIndex = reader.readLong(offsets[0]);
  object.isCompleted = reader.readBool(offsets[1]);
  object.reps = reader.readLongOrNull(offsets[2]);
  object.setNumber = reader.readLong(offsets[3]);
  object.weightKg = reader.readDoubleOrNull(offsets[4]);
  object.weightUnit = reader.readString(offsets[5]);
  return object;
}

P _activeWorkoutSetDraftDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readLongOrNull(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readDoubleOrNull(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension ActiveWorkoutSetDraftQueryFilter on QueryBuilder<
    ActiveWorkoutSetDraft, ActiveWorkoutSetDraft, QFilterCondition> {
  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> exerciseIndexEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'exerciseIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> exerciseIndexGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'exerciseIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> exerciseIndexLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'exerciseIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> exerciseIndexBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'exerciseIndex',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> isCompletedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isCompleted',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> repsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'reps',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> repsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'reps',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> repsEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'reps',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> repsGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'reps',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> repsLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'reps',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> repsBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'reps',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> setNumberEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'setNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> setNumberGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'setNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> setNumberLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'setNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> setNumberBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'setNumber',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightKgIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'weightKg',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightKgIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'weightKg',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightKgEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weightKg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightKgGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'weightKg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightKgLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'weightKg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightKgBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'weightKg',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightUnitEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weightUnit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightUnitGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'weightUnit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightUnitLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'weightUnit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightUnitBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'weightUnit',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightUnitStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'weightUnit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightUnitEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'weightUnit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
          QAfterFilterCondition>
      weightUnitContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'weightUnit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
          QAfterFilterCondition>
      weightUnitMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'weightUnit',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightUnitIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weightUnit',
        value: '',
      ));
    });
  }

  QueryBuilder<ActiveWorkoutSetDraft, ActiveWorkoutSetDraft,
      QAfterFilterCondition> weightUnitIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'weightUnit',
        value: '',
      ));
    });
  }
}

extension ActiveWorkoutSetDraftQueryObject on QueryBuilder<
    ActiveWorkoutSetDraft, ActiveWorkoutSetDraft, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const WorkoutSetLogSchema = Schema(
  name: r'WorkoutSetLog',
  id: -419404866858948409,
  properties: {
    r'isCompleted': PropertySchema(
      id: 0,
      name: r'isCompleted',
      type: IsarType.bool,
    ),
    r'reps': PropertySchema(
      id: 1,
      name: r'reps',
      type: IsarType.long,
    ),
    r'setNumber': PropertySchema(
      id: 2,
      name: r'setNumber',
      type: IsarType.long,
    ),
    r'weightKg': PropertySchema(
      id: 3,
      name: r'weightKg',
      type: IsarType.double,
    ),
    r'weightUnit': PropertySchema(
      id: 4,
      name: r'weightUnit',
      type: IsarType.string,
    )
  },
  estimateSize: _workoutSetLogEstimateSize,
  serialize: _workoutSetLogSerialize,
  deserialize: _workoutSetLogDeserialize,
  deserializeProp: _workoutSetLogDeserializeProp,
);

int _workoutSetLogEstimateSize(
  WorkoutSetLog object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.weightUnit.length * 3;
  return bytesCount;
}

void _workoutSetLogSerialize(
  WorkoutSetLog object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.isCompleted);
  writer.writeLong(offsets[1], object.reps);
  writer.writeLong(offsets[2], object.setNumber);
  writer.writeDouble(offsets[3], object.weightKg);
  writer.writeString(offsets[4], object.weightUnit);
}

WorkoutSetLog _workoutSetLogDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WorkoutSetLog();
  object.isCompleted = reader.readBool(offsets[0]);
  object.reps = reader.readLongOrNull(offsets[1]);
  object.setNumber = reader.readLong(offsets[2]);
  object.weightKg = reader.readDoubleOrNull(offsets[3]);
  object.weightUnit = reader.readString(offsets[4]);
  return object;
}

P _workoutSetLogDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readBool(offset)) as P;
    case 1:
      return (reader.readLongOrNull(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readDoubleOrNull(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension WorkoutSetLogQueryFilter
    on QueryBuilder<WorkoutSetLog, WorkoutSetLog, QFilterCondition> {
  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      isCompletedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isCompleted',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      repsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'reps',
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      repsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'reps',
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition> repsEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'reps',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      repsGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'reps',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      repsLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'reps',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition> repsBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'reps',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      setNumberEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'setNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      setNumberGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'setNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      setNumberLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'setNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      setNumberBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'setNumber',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightKgIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'weightKg',
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightKgIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'weightKg',
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightKgEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weightKg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightKgGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'weightKg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightKgLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'weightKg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightKgBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'weightKg',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightUnitEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weightUnit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightUnitGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'weightUnit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightUnitLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'weightUnit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightUnitBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'weightUnit',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightUnitStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'weightUnit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightUnitEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'weightUnit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightUnitContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'weightUnit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightUnitMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'weightUnit',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightUnitIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weightUnit',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutSetLog, WorkoutSetLog, QAfterFilterCondition>
      weightUnitIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'weightUnit',
        value: '',
      ));
    });
  }
}

extension WorkoutSetLogQueryObject
    on QueryBuilder<WorkoutSetLog, WorkoutSetLog, QFilterCondition> {}
