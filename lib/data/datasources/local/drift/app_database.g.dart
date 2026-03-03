// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $IngredientRecordsTable extends IngredientRecords
    with TableInfo<$IngredientRecordsTable, IngredientRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IngredientRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _originalTextMeta =
      const VerificationMeta('originalText');
  @override
  late final GeneratedColumn<String> originalText = GeneratedColumn<String>(
      'original_text', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _harmfulIngredientsMeta =
      const VerificationMeta('harmfulIngredients');
  @override
  late final GeneratedColumn<String> harmfulIngredients =
      GeneratedColumn<String>('harmful_ingredients', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _ecoImpactMeta =
      const VerificationMeta('ecoImpact');
  @override
  late final GeneratedColumn<String> ecoImpact = GeneratedColumn<String>(
      'eco_impact', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _safetyLevelMeta =
      const VerificationMeta('safetyLevel');
  @override
  late final GeneratedColumn<String> safetyLevel = GeneratedColumn<String>(
      'safety_level', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('mild'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, originalText, harmfulIngredients, ecoImpact, safetyLevel, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ingredient_records';
  @override
  VerificationContext validateIntegrity(Insertable<IngredientRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('original_text')) {
      context.handle(
          _originalTextMeta,
          originalText.isAcceptableOrUnknown(
              data['original_text']!, _originalTextMeta));
    } else if (isInserting) {
      context.missing(_originalTextMeta);
    }
    if (data.containsKey('harmful_ingredients')) {
      context.handle(
          _harmfulIngredientsMeta,
          harmfulIngredients.isAcceptableOrUnknown(
              data['harmful_ingredients']!, _harmfulIngredientsMeta));
    }
    if (data.containsKey('eco_impact')) {
      context.handle(_ecoImpactMeta,
          ecoImpact.isAcceptableOrUnknown(data['eco_impact']!, _ecoImpactMeta));
    }
    if (data.containsKey('safety_level')) {
      context.handle(
          _safetyLevelMeta,
          safetyLevel.isAcceptableOrUnknown(
              data['safety_level']!, _safetyLevelMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IngredientRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IngredientRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      originalText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}original_text'])!,
      harmfulIngredients: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}harmful_ingredients'])!,
      ecoImpact: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}eco_impact'])!,
      safetyLevel: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}safety_level'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $IngredientRecordsTable createAlias(String alias) {
    return $IngredientRecordsTable(attachedDatabase, alias);
  }
}

class IngredientRecord extends DataClass
    implements Insertable<IngredientRecord> {
  /// Primary key อัตโนมัติ
  final int id;

  /// ข้อความส่วนผสมต้นฉบับที่ user scan มา
  final String originalText;

  /// รายการสารอันตรายที่พบ (เก็บเป็น JSON string)
  final String harmfulIngredients;

  /// คำอธิบายผลกระทบต่อสิ่งแวดล้อม
  final String ecoImpact;

  /// ระดับความปลอดภัย: 'safe', 'mild', 'dangerous'
  final String safetyLevel;

  /// วันเวลาที่บันทึก
  final DateTime createdAt;
  const IngredientRecord(
      {required this.id,
      required this.originalText,
      required this.harmfulIngredients,
      required this.ecoImpact,
      required this.safetyLevel,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['original_text'] = Variable<String>(originalText);
    map['harmful_ingredients'] = Variable<String>(harmfulIngredients);
    map['eco_impact'] = Variable<String>(ecoImpact);
    map['safety_level'] = Variable<String>(safetyLevel);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  IngredientRecordsCompanion toCompanion(bool nullToAbsent) {
    return IngredientRecordsCompanion(
      id: Value(id),
      originalText: Value(originalText),
      harmfulIngredients: Value(harmfulIngredients),
      ecoImpact: Value(ecoImpact),
      safetyLevel: Value(safetyLevel),
      createdAt: Value(createdAt),
    );
  }

  factory IngredientRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IngredientRecord(
      id: serializer.fromJson<int>(json['id']),
      originalText: serializer.fromJson<String>(json['originalText']),
      harmfulIngredients:
          serializer.fromJson<String>(json['harmfulIngredients']),
      ecoImpact: serializer.fromJson<String>(json['ecoImpact']),
      safetyLevel: serializer.fromJson<String>(json['safetyLevel']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'originalText': serializer.toJson<String>(originalText),
      'harmfulIngredients': serializer.toJson<String>(harmfulIngredients),
      'ecoImpact': serializer.toJson<String>(ecoImpact),
      'safetyLevel': serializer.toJson<String>(safetyLevel),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  IngredientRecord copyWith(
          {int? id,
          String? originalText,
          String? harmfulIngredients,
          String? ecoImpact,
          String? safetyLevel,
          DateTime? createdAt}) =>
      IngredientRecord(
        id: id ?? this.id,
        originalText: originalText ?? this.originalText,
        harmfulIngredients: harmfulIngredients ?? this.harmfulIngredients,
        ecoImpact: ecoImpact ?? this.ecoImpact,
        safetyLevel: safetyLevel ?? this.safetyLevel,
        createdAt: createdAt ?? this.createdAt,
      );
  IngredientRecord copyWithCompanion(IngredientRecordsCompanion data) {
    return IngredientRecord(
      id: data.id.present ? data.id.value : this.id,
      originalText: data.originalText.present
          ? data.originalText.value
          : this.originalText,
      harmfulIngredients: data.harmfulIngredients.present
          ? data.harmfulIngredients.value
          : this.harmfulIngredients,
      ecoImpact: data.ecoImpact.present ? data.ecoImpact.value : this.ecoImpact,
      safetyLevel:
          data.safetyLevel.present ? data.safetyLevel.value : this.safetyLevel,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IngredientRecord(')
          ..write('id: $id, ')
          ..write('originalText: $originalText, ')
          ..write('harmfulIngredients: $harmfulIngredients, ')
          ..write('ecoImpact: $ecoImpact, ')
          ..write('safetyLevel: $safetyLevel, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, originalText, harmfulIngredients, ecoImpact, safetyLevel, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IngredientRecord &&
          other.id == this.id &&
          other.originalText == this.originalText &&
          other.harmfulIngredients == this.harmfulIngredients &&
          other.ecoImpact == this.ecoImpact &&
          other.safetyLevel == this.safetyLevel &&
          other.createdAt == this.createdAt);
}

class IngredientRecordsCompanion extends UpdateCompanion<IngredientRecord> {
  final Value<int> id;
  final Value<String> originalText;
  final Value<String> harmfulIngredients;
  final Value<String> ecoImpact;
  final Value<String> safetyLevel;
  final Value<DateTime> createdAt;
  const IngredientRecordsCompanion({
    this.id = const Value.absent(),
    this.originalText = const Value.absent(),
    this.harmfulIngredients = const Value.absent(),
    this.ecoImpact = const Value.absent(),
    this.safetyLevel = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  IngredientRecordsCompanion.insert({
    this.id = const Value.absent(),
    required String originalText,
    this.harmfulIngredients = const Value.absent(),
    this.ecoImpact = const Value.absent(),
    this.safetyLevel = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : originalText = Value(originalText);
  static Insertable<IngredientRecord> custom({
    Expression<int>? id,
    Expression<String>? originalText,
    Expression<String>? harmfulIngredients,
    Expression<String>? ecoImpact,
    Expression<String>? safetyLevel,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (originalText != null) 'original_text': originalText,
      if (harmfulIngredients != null) 'harmful_ingredients': harmfulIngredients,
      if (ecoImpact != null) 'eco_impact': ecoImpact,
      if (safetyLevel != null) 'safety_level': safetyLevel,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  IngredientRecordsCompanion copyWith(
      {Value<int>? id,
      Value<String>? originalText,
      Value<String>? harmfulIngredients,
      Value<String>? ecoImpact,
      Value<String>? safetyLevel,
      Value<DateTime>? createdAt}) {
    return IngredientRecordsCompanion(
      id: id ?? this.id,
      originalText: originalText ?? this.originalText,
      harmfulIngredients: harmfulIngredients ?? this.harmfulIngredients,
      ecoImpact: ecoImpact ?? this.ecoImpact,
      safetyLevel: safetyLevel ?? this.safetyLevel,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (originalText.present) {
      map['original_text'] = Variable<String>(originalText.value);
    }
    if (harmfulIngredients.present) {
      map['harmful_ingredients'] = Variable<String>(harmfulIngredients.value);
    }
    if (ecoImpact.present) {
      map['eco_impact'] = Variable<String>(ecoImpact.value);
    }
    if (safetyLevel.present) {
      map['safety_level'] = Variable<String>(safetyLevel.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IngredientRecordsCompanion(')
          ..write('id: $id, ')
          ..write('originalText: $originalText, ')
          ..write('harmfulIngredients: $harmfulIngredients, ')
          ..write('ecoImpact: $ecoImpact, ')
          ..write('safetyLevel: $safetyLevel, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $IngredientRecordsTable ingredientRecords =
      $IngredientRecordsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [ingredientRecords];
}

typedef $$IngredientRecordsTableCreateCompanionBuilder
    = IngredientRecordsCompanion Function({
  Value<int> id,
  required String originalText,
  Value<String> harmfulIngredients,
  Value<String> ecoImpact,
  Value<String> safetyLevel,
  Value<DateTime> createdAt,
});
typedef $$IngredientRecordsTableUpdateCompanionBuilder
    = IngredientRecordsCompanion Function({
  Value<int> id,
  Value<String> originalText,
  Value<String> harmfulIngredients,
  Value<String> ecoImpact,
  Value<String> safetyLevel,
  Value<DateTime> createdAt,
});

class $$IngredientRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $IngredientRecordsTable> {
  $$IngredientRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get originalText => $composableBuilder(
      column: $table.originalText, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get harmfulIngredients => $composableBuilder(
      column: $table.harmfulIngredients,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ecoImpact => $composableBuilder(
      column: $table.ecoImpact, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get safetyLevel => $composableBuilder(
      column: $table.safetyLevel, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$IngredientRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $IngredientRecordsTable> {
  $$IngredientRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get originalText => $composableBuilder(
      column: $table.originalText,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get harmfulIngredients => $composableBuilder(
      column: $table.harmfulIngredients,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ecoImpact => $composableBuilder(
      column: $table.ecoImpact, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get safetyLevel => $composableBuilder(
      column: $table.safetyLevel, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$IngredientRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $IngredientRecordsTable> {
  $$IngredientRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get originalText => $composableBuilder(
      column: $table.originalText, builder: (column) => column);

  GeneratedColumn<String> get harmfulIngredients => $composableBuilder(
      column: $table.harmfulIngredients, builder: (column) => column);

  GeneratedColumn<String> get ecoImpact =>
      $composableBuilder(column: $table.ecoImpact, builder: (column) => column);

  GeneratedColumn<String> get safetyLevel => $composableBuilder(
      column: $table.safetyLevel, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$IngredientRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $IngredientRecordsTable,
    IngredientRecord,
    $$IngredientRecordsTableFilterComposer,
    $$IngredientRecordsTableOrderingComposer,
    $$IngredientRecordsTableAnnotationComposer,
    $$IngredientRecordsTableCreateCompanionBuilder,
    $$IngredientRecordsTableUpdateCompanionBuilder,
    (
      IngredientRecord,
      BaseReferences<_$AppDatabase, $IngredientRecordsTable, IngredientRecord>
    ),
    IngredientRecord,
    PrefetchHooks Function()> {
  $$IngredientRecordsTableTableManager(
      _$AppDatabase db, $IngredientRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IngredientRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IngredientRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IngredientRecordsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> originalText = const Value.absent(),
            Value<String> harmfulIngredients = const Value.absent(),
            Value<String> ecoImpact = const Value.absent(),
            Value<String> safetyLevel = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              IngredientRecordsCompanion(
            id: id,
            originalText: originalText,
            harmfulIngredients: harmfulIngredients,
            ecoImpact: ecoImpact,
            safetyLevel: safetyLevel,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String originalText,
            Value<String> harmfulIngredients = const Value.absent(),
            Value<String> ecoImpact = const Value.absent(),
            Value<String> safetyLevel = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              IngredientRecordsCompanion.insert(
            id: id,
            originalText: originalText,
            harmfulIngredients: harmfulIngredients,
            ecoImpact: ecoImpact,
            safetyLevel: safetyLevel,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$IngredientRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $IngredientRecordsTable,
    IngredientRecord,
    $$IngredientRecordsTableFilterComposer,
    $$IngredientRecordsTableOrderingComposer,
    $$IngredientRecordsTableAnnotationComposer,
    $$IngredientRecordsTableCreateCompanionBuilder,
    $$IngredientRecordsTableUpdateCompanionBuilder,
    (
      IngredientRecord,
      BaseReferences<_$AppDatabase, $IngredientRecordsTable, IngredientRecord>
    ),
    IngredientRecord,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$IngredientRecordsTableTableManager get ingredientRecords =>
      $$IngredientRecordsTableTableManager(_db, _db.ingredientRecords);
}
