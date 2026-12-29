// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $HouseholdProfilesTable extends HouseholdProfiles
    with TableInfo<$HouseholdProfilesTable, HouseholdProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HouseholdProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _householdTypeMeta = const VerificationMeta(
    'householdType',
  );
  @override
  late final GeneratedColumn<String> householdType = GeneratedColumn<String>(
    'household_type',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateTerritoryMeta = const VerificationMeta(
    'stateTerritory',
  );
  @override
  late final GeneratedColumn<String> stateTerritory = GeneratedColumn<String>(
    'state_territory',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 2,
      maxTextLength: 5,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    householdType,
    stateTerritory,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'household_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<HouseholdProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('household_type')) {
      context.handle(
        _householdTypeMeta,
        householdType.isAcceptableOrUnknown(
          data['household_type']!,
          _householdTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_householdTypeMeta);
    }
    if (data.containsKey('state_territory')) {
      context.handle(
        _stateTerritoryMeta,
        stateTerritory.isAcceptableOrUnknown(
          data['state_territory']!,
          _stateTerritoryMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stateTerritoryMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HouseholdProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HouseholdProfileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      householdType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}household_type'],
      )!,
      stateTerritory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state_territory'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $HouseholdProfilesTable createAlias(String alias) {
    return $HouseholdProfilesTable(attachedDatabase, alias);
  }
}

class HouseholdProfileRow extends DataClass
    implements Insertable<HouseholdProfileRow> {
  final int id;
  final String name;
  final String householdType;
  final String stateTerritory;
  final DateTime createdAt;
  final DateTime updatedAt;
  const HouseholdProfileRow({
    required this.id,
    required this.name,
    required this.householdType,
    required this.stateTerritory,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['household_type'] = Variable<String>(householdType);
    map['state_territory'] = Variable<String>(stateTerritory);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  HouseholdProfilesCompanion toCompanion(bool nullToAbsent) {
    return HouseholdProfilesCompanion(
      id: Value(id),
      name: Value(name),
      householdType: Value(householdType),
      stateTerritory: Value(stateTerritory),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory HouseholdProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HouseholdProfileRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      householdType: serializer.fromJson<String>(json['householdType']),
      stateTerritory: serializer.fromJson<String>(json['stateTerritory']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'householdType': serializer.toJson<String>(householdType),
      'stateTerritory': serializer.toJson<String>(stateTerritory),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  HouseholdProfileRow copyWith({
    int? id,
    String? name,
    String? householdType,
    String? stateTerritory,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => HouseholdProfileRow(
    id: id ?? this.id,
    name: name ?? this.name,
    householdType: householdType ?? this.householdType,
    stateTerritory: stateTerritory ?? this.stateTerritory,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HouseholdProfileRow copyWithCompanion(HouseholdProfilesCompanion data) {
    return HouseholdProfileRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      householdType: data.householdType.present
          ? data.householdType.value
          : this.householdType,
      stateTerritory: data.stateTerritory.present
          ? data.stateTerritory.value
          : this.stateTerritory,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HouseholdProfileRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('householdType: $householdType, ')
          ..write('stateTerritory: $stateTerritory, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    householdType,
    stateTerritory,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HouseholdProfileRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.householdType == this.householdType &&
          other.stateTerritory == this.stateTerritory &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class HouseholdProfilesCompanion extends UpdateCompanion<HouseholdProfileRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> householdType;
  final Value<String> stateTerritory;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const HouseholdProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.householdType = const Value.absent(),
    this.stateTerritory = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  HouseholdProfilesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String householdType,
    required String stateTerritory,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       householdType = Value(householdType),
       stateTerritory = Value(stateTerritory);
  static Insertable<HouseholdProfileRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? householdType,
    Expression<String>? stateTerritory,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (householdType != null) 'household_type': householdType,
      if (stateTerritory != null) 'state_territory': stateTerritory,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  HouseholdProfilesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? householdType,
    Value<String>? stateTerritory,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return HouseholdProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      householdType: householdType ?? this.householdType,
      stateTerritory: stateTerritory ?? this.stateTerritory,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (householdType.present) {
      map['household_type'] = Variable<String>(householdType.value);
    }
    if (stateTerritory.present) {
      map['state_territory'] = Variable<String>(stateTerritory.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HouseholdProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('householdType: $householdType, ')
          ..write('stateTerritory: $stateTerritory, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $MembersTable extends Members with TableInfo<$MembersTable, MemberRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _householdIdMeta = const VerificationMeta(
    'householdId',
  );
  @override
  late final GeneratedColumn<int> householdId = GeneratedColumn<int>(
    'household_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL REFERENCES household_profiles(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateOfBirthMeta = const VerificationMeta(
    'dateOfBirth',
  );
  @override
  late final GeneratedColumn<DateTime> dateOfBirth = GeneratedColumn<DateTime>(
    'date_of_birth',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _biologicalSexMeta = const VerificationMeta(
    'biologicalSex',
  );
  @override
  late final GeneratedColumn<String> biologicalSex = GeneratedColumn<String>(
    'biological_sex',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 16,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    householdId,
    name,
    dateOfBirth,
    biologicalSex,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'members';
  @override
  VerificationContext validateIntegrity(
    Insertable<MemberRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('household_id')) {
      context.handle(
        _householdIdMeta,
        householdId.isAcceptableOrUnknown(
          data['household_id']!,
          _householdIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_householdIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('date_of_birth')) {
      context.handle(
        _dateOfBirthMeta,
        dateOfBirth.isAcceptableOrUnknown(
          data['date_of_birth']!,
          _dateOfBirthMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateOfBirthMeta);
    }
    if (data.containsKey('biological_sex')) {
      context.handle(
        _biologicalSexMeta,
        biologicalSex.isAcceptableOrUnknown(
          data['biological_sex']!,
          _biologicalSexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_biologicalSexMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MemberRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MemberRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      householdId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}household_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      dateOfBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_of_birth'],
      )!,
      biologicalSex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}biological_sex'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MembersTable createAlias(String alias) {
    return $MembersTable(attachedDatabase, alias);
  }
}

class MemberRow extends DataClass implements Insertable<MemberRow> {
  final int id;
  final int householdId;
  final String name;
  final DateTime dateOfBirth;
  final String biologicalSex;
  final DateTime createdAt;
  final DateTime updatedAt;
  const MemberRow({
    required this.id,
    required this.householdId,
    required this.name,
    required this.dateOfBirth,
    required this.biologicalSex,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['household_id'] = Variable<int>(householdId);
    map['name'] = Variable<String>(name);
    map['date_of_birth'] = Variable<DateTime>(dateOfBirth);
    map['biological_sex'] = Variable<String>(biologicalSex);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MembersCompanion toCompanion(bool nullToAbsent) {
    return MembersCompanion(
      id: Value(id),
      householdId: Value(householdId),
      name: Value(name),
      dateOfBirth: Value(dateOfBirth),
      biologicalSex: Value(biologicalSex),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MemberRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MemberRow(
      id: serializer.fromJson<int>(json['id']),
      householdId: serializer.fromJson<int>(json['householdId']),
      name: serializer.fromJson<String>(json['name']),
      dateOfBirth: serializer.fromJson<DateTime>(json['dateOfBirth']),
      biologicalSex: serializer.fromJson<String>(json['biologicalSex']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'householdId': serializer.toJson<int>(householdId),
      'name': serializer.toJson<String>(name),
      'dateOfBirth': serializer.toJson<DateTime>(dateOfBirth),
      'biologicalSex': serializer.toJson<String>(biologicalSex),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MemberRow copyWith({
    int? id,
    int? householdId,
    String? name,
    DateTime? dateOfBirth,
    String? biologicalSex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => MemberRow(
    id: id ?? this.id,
    householdId: householdId ?? this.householdId,
    name: name ?? this.name,
    dateOfBirth: dateOfBirth ?? this.dateOfBirth,
    biologicalSex: biologicalSex ?? this.biologicalSex,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MemberRow copyWithCompanion(MembersCompanion data) {
    return MemberRow(
      id: data.id.present ? data.id.value : this.id,
      householdId: data.householdId.present
          ? data.householdId.value
          : this.householdId,
      name: data.name.present ? data.name.value : this.name,
      dateOfBirth: data.dateOfBirth.present
          ? data.dateOfBirth.value
          : this.dateOfBirth,
      biologicalSex: data.biologicalSex.present
          ? data.biologicalSex.value
          : this.biologicalSex,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MemberRow(')
          ..write('id: $id, ')
          ..write('householdId: $householdId, ')
          ..write('name: $name, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('biologicalSex: $biologicalSex, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    householdId,
    name,
    dateOfBirth,
    biologicalSex,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MemberRow &&
          other.id == this.id &&
          other.householdId == this.householdId &&
          other.name == this.name &&
          other.dateOfBirth == this.dateOfBirth &&
          other.biologicalSex == this.biologicalSex &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MembersCompanion extends UpdateCompanion<MemberRow> {
  final Value<int> id;
  final Value<int> householdId;
  final Value<String> name;
  final Value<DateTime> dateOfBirth;
  final Value<String> biologicalSex;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const MembersCompanion({
    this.id = const Value.absent(),
    this.householdId = const Value.absent(),
    this.name = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.biologicalSex = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MembersCompanion.insert({
    this.id = const Value.absent(),
    required int householdId,
    required String name,
    required DateTime dateOfBirth,
    required String biologicalSex,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : householdId = Value(householdId),
       name = Value(name),
       dateOfBirth = Value(dateOfBirth),
       biologicalSex = Value(biologicalSex);
  static Insertable<MemberRow> custom({
    Expression<int>? id,
    Expression<int>? householdId,
    Expression<String>? name,
    Expression<DateTime>? dateOfBirth,
    Expression<String>? biologicalSex,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (householdId != null) 'household_id': householdId,
      if (name != null) 'name': name,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (biologicalSex != null) 'biological_sex': biologicalSex,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MembersCompanion copyWith({
    Value<int>? id,
    Value<int>? householdId,
    Value<String>? name,
    Value<DateTime>? dateOfBirth,
    Value<String>? biologicalSex,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return MembersCompanion(
      id: id ?? this.id,
      householdId: householdId ?? this.householdId,
      name: name ?? this.name,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      biologicalSex: biologicalSex ?? this.biologicalSex,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (householdId.present) {
      map['household_id'] = Variable<int>(householdId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth.value);
    }
    if (biologicalSex.present) {
      map['biological_sex'] = Variable<String>(biologicalSex.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MembersCompanion(')
          ..write('id: $id, ')
          ..write('householdId: $householdId, ')
          ..write('name: $name, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('biologicalSex: $biologicalSex, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $RegulatoryRateTablesTable extends RegulatoryRateTables
    with TableInfo<$RegulatoryRateTablesTable, RegulatoryRateTableRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RegulatoryRateTablesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 180,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorityMeta = const VerificationMeta(
    'authority',
  );
  @override
  late final GeneratedColumn<String> authority = GeneratedColumn<String>(
    'authority',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceUrlMeta = const VerificationMeta(
    'sourceUrl',
  );
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
    'source_url',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 500,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effectiveFromMeta = const VerificationMeta(
    'effectiveFrom',
  );
  @override
  late final GeneratedColumn<DateTime> effectiveFrom =
      GeneratedColumn<DateTime>(
        'effective_from',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _effectiveToMeta = const VerificationMeta(
    'effectiveTo',
  );
  @override
  late final GeneratedColumn<DateTime> effectiveTo = GeneratedColumn<DateTime>(
    'effective_to',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    name,
    authority,
    sourceUrl,
    effectiveFrom,
    effectiveTo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'regulatory_rate_tables';
  @override
  VerificationContext validateIntegrity(
    Insertable<RegulatoryRateTableRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('authority')) {
      context.handle(
        _authorityMeta,
        authority.isAcceptableOrUnknown(data['authority']!, _authorityMeta),
      );
    } else if (isInserting) {
      context.missing(_authorityMeta);
    }
    if (data.containsKey('source_url')) {
      context.handle(
        _sourceUrlMeta,
        sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceUrlMeta);
    }
    if (data.containsKey('effective_from')) {
      context.handle(
        _effectiveFromMeta,
        effectiveFrom.isAcceptableOrUnknown(
          data['effective_from']!,
          _effectiveFromMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveFromMeta);
    }
    if (data.containsKey('effective_to')) {
      context.handle(
        _effectiveToMeta,
        effectiveTo.isAcceptableOrUnknown(
          data['effective_to']!,
          _effectiveToMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {code, effectiveFrom},
  ];
  @override
  RegulatoryRateTableRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RegulatoryRateTableRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      authority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}authority'],
      )!,
      sourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_url'],
      )!,
      effectiveFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}effective_from'],
      )!,
      effectiveTo: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}effective_to'],
      ),
    );
  }

  @override
  $RegulatoryRateTablesTable createAlias(String alias) {
    return $RegulatoryRateTablesTable(attachedDatabase, alias);
  }
}

class RegulatoryRateTableRow extends DataClass
    implements Insertable<RegulatoryRateTableRow> {
  final int id;
  final String code;
  final String name;
  final String authority;
  final String sourceUrl;
  final DateTime effectiveFrom;
  final DateTime? effectiveTo;
  const RegulatoryRateTableRow({
    required this.id,
    required this.code,
    required this.name,
    required this.authority,
    required this.sourceUrl,
    required this.effectiveFrom,
    this.effectiveTo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['authority'] = Variable<String>(authority);
    map['source_url'] = Variable<String>(sourceUrl);
    map['effective_from'] = Variable<DateTime>(effectiveFrom);
    if (!nullToAbsent || effectiveTo != null) {
      map['effective_to'] = Variable<DateTime>(effectiveTo);
    }
    return map;
  }

  RegulatoryRateTablesCompanion toCompanion(bool nullToAbsent) {
    return RegulatoryRateTablesCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      authority: Value(authority),
      sourceUrl: Value(sourceUrl),
      effectiveFrom: Value(effectiveFrom),
      effectiveTo: effectiveTo == null && nullToAbsent
          ? const Value.absent()
          : Value(effectiveTo),
    );
  }

  factory RegulatoryRateTableRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RegulatoryRateTableRow(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      authority: serializer.fromJson<String>(json['authority']),
      sourceUrl: serializer.fromJson<String>(json['sourceUrl']),
      effectiveFrom: serializer.fromJson<DateTime>(json['effectiveFrom']),
      effectiveTo: serializer.fromJson<DateTime?>(json['effectiveTo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'authority': serializer.toJson<String>(authority),
      'sourceUrl': serializer.toJson<String>(sourceUrl),
      'effectiveFrom': serializer.toJson<DateTime>(effectiveFrom),
      'effectiveTo': serializer.toJson<DateTime?>(effectiveTo),
    };
  }

  RegulatoryRateTableRow copyWith({
    int? id,
    String? code,
    String? name,
    String? authority,
    String? sourceUrl,
    DateTime? effectiveFrom,
    Value<DateTime?> effectiveTo = const Value.absent(),
  }) => RegulatoryRateTableRow(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    authority: authority ?? this.authority,
    sourceUrl: sourceUrl ?? this.sourceUrl,
    effectiveFrom: effectiveFrom ?? this.effectiveFrom,
    effectiveTo: effectiveTo.present ? effectiveTo.value : this.effectiveTo,
  );
  RegulatoryRateTableRow copyWithCompanion(RegulatoryRateTablesCompanion data) {
    return RegulatoryRateTableRow(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      authority: data.authority.present ? data.authority.value : this.authority,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
      effectiveFrom: data.effectiveFrom.present
          ? data.effectiveFrom.value
          : this.effectiveFrom,
      effectiveTo: data.effectiveTo.present
          ? data.effectiveTo.value
          : this.effectiveTo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RegulatoryRateTableRow(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('authority: $authority, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('effectiveTo: $effectiveTo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    code,
    name,
    authority,
    sourceUrl,
    effectiveFrom,
    effectiveTo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RegulatoryRateTableRow &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.authority == this.authority &&
          other.sourceUrl == this.sourceUrl &&
          other.effectiveFrom == this.effectiveFrom &&
          other.effectiveTo == this.effectiveTo);
}

class RegulatoryRateTablesCompanion
    extends UpdateCompanion<RegulatoryRateTableRow> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> name;
  final Value<String> authority;
  final Value<String> sourceUrl;
  final Value<DateTime> effectiveFrom;
  final Value<DateTime?> effectiveTo;
  const RegulatoryRateTablesCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.authority = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.effectiveFrom = const Value.absent(),
    this.effectiveTo = const Value.absent(),
  });
  RegulatoryRateTablesCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String name,
    required String authority,
    required String sourceUrl,
    required DateTime effectiveFrom,
    this.effectiveTo = const Value.absent(),
  }) : code = Value(code),
       name = Value(name),
       authority = Value(authority),
       sourceUrl = Value(sourceUrl),
       effectiveFrom = Value(effectiveFrom);
  static Insertable<RegulatoryRateTableRow> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? authority,
    Expression<String>? sourceUrl,
    Expression<DateTime>? effectiveFrom,
    Expression<DateTime>? effectiveTo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (authority != null) 'authority': authority,
      if (sourceUrl != null) 'source_url': sourceUrl,
      if (effectiveFrom != null) 'effective_from': effectiveFrom,
      if (effectiveTo != null) 'effective_to': effectiveTo,
    });
  }

  RegulatoryRateTablesCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? name,
    Value<String>? authority,
    Value<String>? sourceUrl,
    Value<DateTime>? effectiveFrom,
    Value<DateTime?>? effectiveTo,
  }) {
    return RegulatoryRateTablesCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      authority: authority ?? this.authority,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      effectiveFrom: effectiveFrom ?? this.effectiveFrom,
      effectiveTo: effectiveTo ?? this.effectiveTo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (authority.present) {
      map['authority'] = Variable<String>(authority.value);
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    if (effectiveFrom.present) {
      map['effective_from'] = Variable<DateTime>(effectiveFrom.value);
    }
    if (effectiveTo.present) {
      map['effective_to'] = Variable<DateTime>(effectiveTo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RegulatoryRateTablesCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('authority: $authority, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('effectiveTo: $effectiveTo')
          ..write(')'))
        .toString();
  }
}

class $RegulatoryRateValuesTable extends RegulatoryRateValues
    with TableInfo<$RegulatoryRateValuesTable, RegulatoryRateValueRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RegulatoryRateValuesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _rateTableIdMeta = const VerificationMeta(
    'rateTableId',
  );
  @override
  late final GeneratedColumn<int> rateTableId = GeneratedColumn<int>(
    'rate_table_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL REFERENCES regulatory_rate_tables(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _metricKeyMeta = const VerificationMeta(
    'metricKey',
  );
  @override
  late final GeneratedColumn<String> metricKey = GeneratedColumn<String>(
    'metric_key',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _metricValueMeta = const VerificationMeta(
    'metricValue',
  );
  @override
  late final GeneratedColumn<double> metricValue = GeneratedColumn<double>(
    'metric_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    rateTableId,
    metricKey,
    metricValue,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'regulatory_rate_values';
  @override
  VerificationContext validateIntegrity(
    Insertable<RegulatoryRateValueRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('rate_table_id')) {
      context.handle(
        _rateTableIdMeta,
        rateTableId.isAcceptableOrUnknown(
          data['rate_table_id']!,
          _rateTableIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rateTableIdMeta);
    }
    if (data.containsKey('metric_key')) {
      context.handle(
        _metricKeyMeta,
        metricKey.isAcceptableOrUnknown(data['metric_key']!, _metricKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_metricKeyMeta);
    }
    if (data.containsKey('metric_value')) {
      context.handle(
        _metricValueMeta,
        metricValue.isAcceptableOrUnknown(
          data['metric_value']!,
          _metricValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_metricValueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {rateTableId, metricKey},
  ];
  @override
  RegulatoryRateValueRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RegulatoryRateValueRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      rateTableId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rate_table_id'],
      )!,
      metricKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metric_key'],
      )!,
      metricValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}metric_value'],
      )!,
    );
  }

  @override
  $RegulatoryRateValuesTable createAlias(String alias) {
    return $RegulatoryRateValuesTable(attachedDatabase, alias);
  }
}

class RegulatoryRateValueRow extends DataClass
    implements Insertable<RegulatoryRateValueRow> {
  final int id;
  final int rateTableId;
  final String metricKey;
  final double metricValue;
  const RegulatoryRateValueRow({
    required this.id,
    required this.rateTableId,
    required this.metricKey,
    required this.metricValue,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['rate_table_id'] = Variable<int>(rateTableId);
    map['metric_key'] = Variable<String>(metricKey);
    map['metric_value'] = Variable<double>(metricValue);
    return map;
  }

  RegulatoryRateValuesCompanion toCompanion(bool nullToAbsent) {
    return RegulatoryRateValuesCompanion(
      id: Value(id),
      rateTableId: Value(rateTableId),
      metricKey: Value(metricKey),
      metricValue: Value(metricValue),
    );
  }

  factory RegulatoryRateValueRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RegulatoryRateValueRow(
      id: serializer.fromJson<int>(json['id']),
      rateTableId: serializer.fromJson<int>(json['rateTableId']),
      metricKey: serializer.fromJson<String>(json['metricKey']),
      metricValue: serializer.fromJson<double>(json['metricValue']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'rateTableId': serializer.toJson<int>(rateTableId),
      'metricKey': serializer.toJson<String>(metricKey),
      'metricValue': serializer.toJson<double>(metricValue),
    };
  }

  RegulatoryRateValueRow copyWith({
    int? id,
    int? rateTableId,
    String? metricKey,
    double? metricValue,
  }) => RegulatoryRateValueRow(
    id: id ?? this.id,
    rateTableId: rateTableId ?? this.rateTableId,
    metricKey: metricKey ?? this.metricKey,
    metricValue: metricValue ?? this.metricValue,
  );
  RegulatoryRateValueRow copyWithCompanion(RegulatoryRateValuesCompanion data) {
    return RegulatoryRateValueRow(
      id: data.id.present ? data.id.value : this.id,
      rateTableId: data.rateTableId.present
          ? data.rateTableId.value
          : this.rateTableId,
      metricKey: data.metricKey.present ? data.metricKey.value : this.metricKey,
      metricValue: data.metricValue.present
          ? data.metricValue.value
          : this.metricValue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RegulatoryRateValueRow(')
          ..write('id: $id, ')
          ..write('rateTableId: $rateTableId, ')
          ..write('metricKey: $metricKey, ')
          ..write('metricValue: $metricValue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, rateTableId, metricKey, metricValue);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RegulatoryRateValueRow &&
          other.id == this.id &&
          other.rateTableId == this.rateTableId &&
          other.metricKey == this.metricKey &&
          other.metricValue == this.metricValue);
}

class RegulatoryRateValuesCompanion
    extends UpdateCompanion<RegulatoryRateValueRow> {
  final Value<int> id;
  final Value<int> rateTableId;
  final Value<String> metricKey;
  final Value<double> metricValue;
  const RegulatoryRateValuesCompanion({
    this.id = const Value.absent(),
    this.rateTableId = const Value.absent(),
    this.metricKey = const Value.absent(),
    this.metricValue = const Value.absent(),
  });
  RegulatoryRateValuesCompanion.insert({
    this.id = const Value.absent(),
    required int rateTableId,
    required String metricKey,
    required double metricValue,
  }) : rateTableId = Value(rateTableId),
       metricKey = Value(metricKey),
       metricValue = Value(metricValue);
  static Insertable<RegulatoryRateValueRow> custom({
    Expression<int>? id,
    Expression<int>? rateTableId,
    Expression<String>? metricKey,
    Expression<double>? metricValue,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (rateTableId != null) 'rate_table_id': rateTableId,
      if (metricKey != null) 'metric_key': metricKey,
      if (metricValue != null) 'metric_value': metricValue,
    });
  }

  RegulatoryRateValuesCompanion copyWith({
    Value<int>? id,
    Value<int>? rateTableId,
    Value<String>? metricKey,
    Value<double>? metricValue,
  }) {
    return RegulatoryRateValuesCompanion(
      id: id ?? this.id,
      rateTableId: rateTableId ?? this.rateTableId,
      metricKey: metricKey ?? this.metricKey,
      metricValue: metricValue ?? this.metricValue,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (rateTableId.present) {
      map['rate_table_id'] = Variable<int>(rateTableId.value);
    }
    if (metricKey.present) {
      map['metric_key'] = Variable<String>(metricKey.value);
    }
    if (metricValue.present) {
      map['metric_value'] = Variable<double>(metricValue.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RegulatoryRateValuesCompanion(')
          ..write('id: $id, ')
          ..write('rateTableId: $rateTableId, ')
          ..write('metricKey: $metricKey, ')
          ..write('metricValue: $metricValue')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _settingKeyMeta = const VerificationMeta(
    'settingKey',
  );
  @override
  late final GeneratedColumn<String> settingKey = GeneratedColumn<String>(
    'setting_key',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _settingValueMeta = const VerificationMeta(
    'settingValue',
  );
  @override
  late final GeneratedColumn<String> settingValue = GeneratedColumn<String>(
    'setting_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    settingKey,
    settingValue,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('setting_key')) {
      context.handle(
        _settingKeyMeta,
        settingKey.isAcceptableOrUnknown(data['setting_key']!, _settingKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_settingKeyMeta);
    }
    if (data.containsKey('setting_value')) {
      context.handle(
        _settingValueMeta,
        settingValue.isAcceptableOrUnknown(
          data['setting_value']!,
          _settingValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_settingValueMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      settingKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setting_key'],
      )!,
      settingValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setting_value'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSettingRow extends DataClass implements Insertable<AppSettingRow> {
  final int id;
  final String settingKey;
  final String settingValue;
  final DateTime updatedAt;
  const AppSettingRow({
    required this.id,
    required this.settingKey,
    required this.settingValue,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['setting_key'] = Variable<String>(settingKey);
    map['setting_value'] = Variable<String>(settingValue);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      settingKey: Value(settingKey),
      settingValue: Value(settingValue),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingRow(
      id: serializer.fromJson<int>(json['id']),
      settingKey: serializer.fromJson<String>(json['settingKey']),
      settingValue: serializer.fromJson<String>(json['settingValue']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'settingKey': serializer.toJson<String>(settingKey),
      'settingValue': serializer.toJson<String>(settingValue),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppSettingRow copyWith({
    int? id,
    String? settingKey,
    String? settingValue,
    DateTime? updatedAt,
  }) => AppSettingRow(
    id: id ?? this.id,
    settingKey: settingKey ?? this.settingKey,
    settingValue: settingValue ?? this.settingValue,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AppSettingRow copyWithCompanion(AppSettingsCompanion data) {
    return AppSettingRow(
      id: data.id.present ? data.id.value : this.id,
      settingKey: data.settingKey.present
          ? data.settingKey.value
          : this.settingKey,
      settingValue: data.settingValue.present
          ? data.settingValue.value
          : this.settingValue,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingRow(')
          ..write('id: $id, ')
          ..write('settingKey: $settingKey, ')
          ..write('settingValue: $settingValue, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, settingKey, settingValue, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingRow &&
          other.id == this.id &&
          other.settingKey == this.settingKey &&
          other.settingValue == this.settingValue &&
          other.updatedAt == this.updatedAt);
}

class AppSettingsCompanion extends UpdateCompanion<AppSettingRow> {
  final Value<int> id;
  final Value<String> settingKey;
  final Value<String> settingValue;
  final Value<DateTime> updatedAt;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.settingKey = const Value.absent(),
    this.settingValue = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    required String settingKey,
    required String settingValue,
    this.updatedAt = const Value.absent(),
  }) : settingKey = Value(settingKey),
       settingValue = Value(settingValue);
  static Insertable<AppSettingRow> custom({
    Expression<int>? id,
    Expression<String>? settingKey,
    Expression<String>? settingValue,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (settingKey != null) 'setting_key': settingKey,
      if (settingValue != null) 'setting_value': settingValue,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? settingKey,
    Value<String>? settingValue,
    Value<DateTime>? updatedAt,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      settingKey: settingKey ?? this.settingKey,
      settingValue: settingValue ?? this.settingValue,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (settingKey.present) {
      map['setting_key'] = Variable<String>(settingKey.value);
    }
    if (settingValue.present) {
      map['setting_value'] = Variable<String>(settingValue.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('settingKey: $settingKey, ')
          ..write('settingValue: $settingValue, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $HouseholdProfilesTable householdProfiles =
      $HouseholdProfilesTable(this);
  late final $MembersTable members = $MembersTable(this);
  late final $RegulatoryRateTablesTable regulatoryRateTables =
      $RegulatoryRateTablesTable(this);
  late final $RegulatoryRateValuesTable regulatoryRateValues =
      $RegulatoryRateValuesTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    householdProfiles,
    members,
    regulatoryRateTables,
    regulatoryRateValues,
    appSettings,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'household_profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('members', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'regulatory_rate_tables',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('regulatory_rate_values', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$HouseholdProfilesTableCreateCompanionBuilder =
    HouseholdProfilesCompanion Function({
      Value<int> id,
      required String name,
      required String householdType,
      required String stateTerritory,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$HouseholdProfilesTableUpdateCompanionBuilder =
    HouseholdProfilesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> householdType,
      Value<String> stateTerritory,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$HouseholdProfilesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $HouseholdProfilesTable,
          HouseholdProfileRow
        > {
  $$HouseholdProfilesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$MembersTable, List<MemberRow>> _membersRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.members,
    aliasName: $_aliasNameGenerator(
      db.householdProfiles.id,
      db.members.householdId,
    ),
  );

  $$MembersTableProcessedTableManager get membersRefs {
    final manager = $$MembersTableTableManager(
      $_db,
      $_db.members,
    ).filter((f) => f.householdId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_membersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HouseholdProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $HouseholdProfilesTable> {
  $$HouseholdProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get householdType => $composableBuilder(
    column: $table.householdType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stateTerritory => $composableBuilder(
    column: $table.stateTerritory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> membersRefs(
    Expression<bool> Function($$MembersTableFilterComposer f) f,
  ) {
    final $$MembersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.householdId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableFilterComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HouseholdProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $HouseholdProfilesTable> {
  $$HouseholdProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get householdType => $composableBuilder(
    column: $table.householdType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stateTerritory => $composableBuilder(
    column: $table.stateTerritory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HouseholdProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HouseholdProfilesTable> {
  $$HouseholdProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get householdType => $composableBuilder(
    column: $table.householdType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stateTerritory => $composableBuilder(
    column: $table.stateTerritory,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> membersRefs<T extends Object>(
    Expression<T> Function($$MembersTableAnnotationComposer a) f,
  ) {
    final $$MembersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.householdId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableAnnotationComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HouseholdProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HouseholdProfilesTable,
          HouseholdProfileRow,
          $$HouseholdProfilesTableFilterComposer,
          $$HouseholdProfilesTableOrderingComposer,
          $$HouseholdProfilesTableAnnotationComposer,
          $$HouseholdProfilesTableCreateCompanionBuilder,
          $$HouseholdProfilesTableUpdateCompanionBuilder,
          (HouseholdProfileRow, $$HouseholdProfilesTableReferences),
          HouseholdProfileRow,
          PrefetchHooks Function({bool membersRefs})
        > {
  $$HouseholdProfilesTableTableManager(
    _$AppDatabase db,
    $HouseholdProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HouseholdProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HouseholdProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HouseholdProfilesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> householdType = const Value.absent(),
                Value<String> stateTerritory = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => HouseholdProfilesCompanion(
                id: id,
                name: name,
                householdType: householdType,
                stateTerritory: stateTerritory,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String householdType,
                required String stateTerritory,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => HouseholdProfilesCompanion.insert(
                id: id,
                name: name,
                householdType: householdType,
                stateTerritory: stateTerritory,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HouseholdProfilesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({membersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (membersRefs) db.members],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (membersRefs)
                    await $_getPrefetchedData<
                      HouseholdProfileRow,
                      $HouseholdProfilesTable,
                      MemberRow
                    >(
                      currentTable: table,
                      referencedTable: $$HouseholdProfilesTableReferences
                          ._membersRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$HouseholdProfilesTableReferences(
                            db,
                            table,
                            p0,
                          ).membersRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.householdId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$HouseholdProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HouseholdProfilesTable,
      HouseholdProfileRow,
      $$HouseholdProfilesTableFilterComposer,
      $$HouseholdProfilesTableOrderingComposer,
      $$HouseholdProfilesTableAnnotationComposer,
      $$HouseholdProfilesTableCreateCompanionBuilder,
      $$HouseholdProfilesTableUpdateCompanionBuilder,
      (HouseholdProfileRow, $$HouseholdProfilesTableReferences),
      HouseholdProfileRow,
      PrefetchHooks Function({bool membersRefs})
    >;
typedef $$MembersTableCreateCompanionBuilder =
    MembersCompanion Function({
      Value<int> id,
      required int householdId,
      required String name,
      required DateTime dateOfBirth,
      required String biologicalSex,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$MembersTableUpdateCompanionBuilder =
    MembersCompanion Function({
      Value<int> id,
      Value<int> householdId,
      Value<String> name,
      Value<DateTime> dateOfBirth,
      Value<String> biologicalSex,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$MembersTableReferences
    extends BaseReferences<_$AppDatabase, $MembersTable, MemberRow> {
  $$MembersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $HouseholdProfilesTable _householdIdTable(_$AppDatabase db) =>
      db.householdProfiles.createAlias(
        $_aliasNameGenerator(db.members.householdId, db.householdProfiles.id),
      );

  $$HouseholdProfilesTableProcessedTableManager get householdId {
    final $_column = $_itemColumn<int>('household_id')!;

    final manager = $$HouseholdProfilesTableTableManager(
      $_db,
      $_db.householdProfiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_householdIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MembersTableFilterComposer
    extends Composer<_$AppDatabase, $MembersTable> {
  $$MembersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get biologicalSex => $composableBuilder(
    column: $table.biologicalSex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$HouseholdProfilesTableFilterComposer get householdId {
    final $$HouseholdProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.householdId,
      referencedTable: $db.householdProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HouseholdProfilesTableFilterComposer(
            $db: $db,
            $table: $db.householdProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MembersTableOrderingComposer
    extends Composer<_$AppDatabase, $MembersTable> {
  $$MembersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get biologicalSex => $composableBuilder(
    column: $table.biologicalSex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$HouseholdProfilesTableOrderingComposer get householdId {
    final $$HouseholdProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.householdId,
      referencedTable: $db.householdProfiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HouseholdProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.householdProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MembersTableAnnotationComposer
    extends Composer<_$AppDatabase, $MembersTable> {
  $$MembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get biologicalSex => $composableBuilder(
    column: $table.biologicalSex,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$HouseholdProfilesTableAnnotationComposer get householdId {
    final $$HouseholdProfilesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.householdId,
          referencedTable: $db.householdProfiles,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HouseholdProfilesTableAnnotationComposer(
                $db: $db,
                $table: $db.householdProfiles,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$MembersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MembersTable,
          MemberRow,
          $$MembersTableFilterComposer,
          $$MembersTableOrderingComposer,
          $$MembersTableAnnotationComposer,
          $$MembersTableCreateCompanionBuilder,
          $$MembersTableUpdateCompanionBuilder,
          (MemberRow, $$MembersTableReferences),
          MemberRow,
          PrefetchHooks Function({bool householdId})
        > {
  $$MembersTableTableManager(_$AppDatabase db, $MembersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MembersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MembersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MembersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> householdId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> dateOfBirth = const Value.absent(),
                Value<String> biologicalSex = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => MembersCompanion(
                id: id,
                householdId: householdId,
                name: name,
                dateOfBirth: dateOfBirth,
                biologicalSex: biologicalSex,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int householdId,
                required String name,
                required DateTime dateOfBirth,
                required String biologicalSex,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => MembersCompanion.insert(
                id: id,
                householdId: householdId,
                name: name,
                dateOfBirth: dateOfBirth,
                biologicalSex: biologicalSex,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MembersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({householdId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (householdId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.householdId,
                                referencedTable: $$MembersTableReferences
                                    ._householdIdTable(db),
                                referencedColumn: $$MembersTableReferences
                                    ._householdIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MembersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MembersTable,
      MemberRow,
      $$MembersTableFilterComposer,
      $$MembersTableOrderingComposer,
      $$MembersTableAnnotationComposer,
      $$MembersTableCreateCompanionBuilder,
      $$MembersTableUpdateCompanionBuilder,
      (MemberRow, $$MembersTableReferences),
      MemberRow,
      PrefetchHooks Function({bool householdId})
    >;
typedef $$RegulatoryRateTablesTableCreateCompanionBuilder =
    RegulatoryRateTablesCompanion Function({
      Value<int> id,
      required String code,
      required String name,
      required String authority,
      required String sourceUrl,
      required DateTime effectiveFrom,
      Value<DateTime?> effectiveTo,
    });
typedef $$RegulatoryRateTablesTableUpdateCompanionBuilder =
    RegulatoryRateTablesCompanion Function({
      Value<int> id,
      Value<String> code,
      Value<String> name,
      Value<String> authority,
      Value<String> sourceUrl,
      Value<DateTime> effectiveFrom,
      Value<DateTime?> effectiveTo,
    });

final class $$RegulatoryRateTablesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $RegulatoryRateTablesTable,
          RegulatoryRateTableRow
        > {
  $$RegulatoryRateTablesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $RegulatoryRateValuesTable,
    List<RegulatoryRateValueRow>
  >
  _regulatoryRateValuesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.regulatoryRateValues,
        aliasName: $_aliasNameGenerator(
          db.regulatoryRateTables.id,
          db.regulatoryRateValues.rateTableId,
        ),
      );

  $$RegulatoryRateValuesTableProcessedTableManager
  get regulatoryRateValuesRefs {
    final manager = $$RegulatoryRateValuesTableTableManager(
      $_db,
      $_db.regulatoryRateValues,
    ).filter((f) => f.rateTableId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _regulatoryRateValuesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RegulatoryRateTablesTableFilterComposer
    extends Composer<_$AppDatabase, $RegulatoryRateTablesTable> {
  $$RegulatoryRateTablesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authority => $composableBuilder(
    column: $table.authority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get effectiveTo => $composableBuilder(
    column: $table.effectiveTo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> regulatoryRateValuesRefs(
    Expression<bool> Function($$RegulatoryRateValuesTableFilterComposer f) f,
  ) {
    final $$RegulatoryRateValuesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.regulatoryRateValues,
      getReferencedColumn: (t) => t.rateTableId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegulatoryRateValuesTableFilterComposer(
            $db: $db,
            $table: $db.regulatoryRateValues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RegulatoryRateTablesTableOrderingComposer
    extends Composer<_$AppDatabase, $RegulatoryRateTablesTable> {
  $$RegulatoryRateTablesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authority => $composableBuilder(
    column: $table.authority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get effectiveTo => $composableBuilder(
    column: $table.effectiveTo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RegulatoryRateTablesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RegulatoryRateTablesTable> {
  $$RegulatoryRateTablesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get authority =>
      $composableBuilder(column: $table.authority, builder: (column) => column);

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get effectiveTo => $composableBuilder(
    column: $table.effectiveTo,
    builder: (column) => column,
  );

  Expression<T> regulatoryRateValuesRefs<T extends Object>(
    Expression<T> Function($$RegulatoryRateValuesTableAnnotationComposer a) f,
  ) {
    final $$RegulatoryRateValuesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.regulatoryRateValues,
          getReferencedColumn: (t) => t.rateTableId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RegulatoryRateValuesTableAnnotationComposer(
                $db: $db,
                $table: $db.regulatoryRateValues,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$RegulatoryRateTablesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RegulatoryRateTablesTable,
          RegulatoryRateTableRow,
          $$RegulatoryRateTablesTableFilterComposer,
          $$RegulatoryRateTablesTableOrderingComposer,
          $$RegulatoryRateTablesTableAnnotationComposer,
          $$RegulatoryRateTablesTableCreateCompanionBuilder,
          $$RegulatoryRateTablesTableUpdateCompanionBuilder,
          (RegulatoryRateTableRow, $$RegulatoryRateTablesTableReferences),
          RegulatoryRateTableRow,
          PrefetchHooks Function({bool regulatoryRateValuesRefs})
        > {
  $$RegulatoryRateTablesTableTableManager(
    _$AppDatabase db,
    $RegulatoryRateTablesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RegulatoryRateTablesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RegulatoryRateTablesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RegulatoryRateTablesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> authority = const Value.absent(),
                Value<String> sourceUrl = const Value.absent(),
                Value<DateTime> effectiveFrom = const Value.absent(),
                Value<DateTime?> effectiveTo = const Value.absent(),
              }) => RegulatoryRateTablesCompanion(
                id: id,
                code: code,
                name: name,
                authority: authority,
                sourceUrl: sourceUrl,
                effectiveFrom: effectiveFrom,
                effectiveTo: effectiveTo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String name,
                required String authority,
                required String sourceUrl,
                required DateTime effectiveFrom,
                Value<DateTime?> effectiveTo = const Value.absent(),
              }) => RegulatoryRateTablesCompanion.insert(
                id: id,
                code: code,
                name: name,
                authority: authority,
                sourceUrl: sourceUrl,
                effectiveFrom: effectiveFrom,
                effectiveTo: effectiveTo,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RegulatoryRateTablesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({regulatoryRateValuesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (regulatoryRateValuesRefs) db.regulatoryRateValues,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (regulatoryRateValuesRefs)
                    await $_getPrefetchedData<
                      RegulatoryRateTableRow,
                      $RegulatoryRateTablesTable,
                      RegulatoryRateValueRow
                    >(
                      currentTable: table,
                      referencedTable: $$RegulatoryRateTablesTableReferences
                          ._regulatoryRateValuesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$RegulatoryRateTablesTableReferences(
                            db,
                            table,
                            p0,
                          ).regulatoryRateValuesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.rateTableId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RegulatoryRateTablesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RegulatoryRateTablesTable,
      RegulatoryRateTableRow,
      $$RegulatoryRateTablesTableFilterComposer,
      $$RegulatoryRateTablesTableOrderingComposer,
      $$RegulatoryRateTablesTableAnnotationComposer,
      $$RegulatoryRateTablesTableCreateCompanionBuilder,
      $$RegulatoryRateTablesTableUpdateCompanionBuilder,
      (RegulatoryRateTableRow, $$RegulatoryRateTablesTableReferences),
      RegulatoryRateTableRow,
      PrefetchHooks Function({bool regulatoryRateValuesRefs})
    >;
typedef $$RegulatoryRateValuesTableCreateCompanionBuilder =
    RegulatoryRateValuesCompanion Function({
      Value<int> id,
      required int rateTableId,
      required String metricKey,
      required double metricValue,
    });
typedef $$RegulatoryRateValuesTableUpdateCompanionBuilder =
    RegulatoryRateValuesCompanion Function({
      Value<int> id,
      Value<int> rateTableId,
      Value<String> metricKey,
      Value<double> metricValue,
    });

final class $$RegulatoryRateValuesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $RegulatoryRateValuesTable,
          RegulatoryRateValueRow
        > {
  $$RegulatoryRateValuesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RegulatoryRateTablesTable _rateTableIdTable(_$AppDatabase db) =>
      db.regulatoryRateTables.createAlias(
        $_aliasNameGenerator(
          db.regulatoryRateValues.rateTableId,
          db.regulatoryRateTables.id,
        ),
      );

  $$RegulatoryRateTablesTableProcessedTableManager get rateTableId {
    final $_column = $_itemColumn<int>('rate_table_id')!;

    final manager = $$RegulatoryRateTablesTableTableManager(
      $_db,
      $_db.regulatoryRateTables,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_rateTableIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RegulatoryRateValuesTableFilterComposer
    extends Composer<_$AppDatabase, $RegulatoryRateValuesTable> {
  $$RegulatoryRateValuesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metricKey => $composableBuilder(
    column: $table.metricKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get metricValue => $composableBuilder(
    column: $table.metricValue,
    builder: (column) => ColumnFilters(column),
  );

  $$RegulatoryRateTablesTableFilterComposer get rateTableId {
    final $$RegulatoryRateTablesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.rateTableId,
      referencedTable: $db.regulatoryRateTables,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegulatoryRateTablesTableFilterComposer(
            $db: $db,
            $table: $db.regulatoryRateTables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RegulatoryRateValuesTableOrderingComposer
    extends Composer<_$AppDatabase, $RegulatoryRateValuesTable> {
  $$RegulatoryRateValuesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metricKey => $composableBuilder(
    column: $table.metricKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get metricValue => $composableBuilder(
    column: $table.metricValue,
    builder: (column) => ColumnOrderings(column),
  );

  $$RegulatoryRateTablesTableOrderingComposer get rateTableId {
    final $$RegulatoryRateTablesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.rateTableId,
          referencedTable: $db.regulatoryRateTables,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RegulatoryRateTablesTableOrderingComposer(
                $db: $db,
                $table: $db.regulatoryRateTables,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$RegulatoryRateValuesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RegulatoryRateValuesTable> {
  $$RegulatoryRateValuesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get metricKey =>
      $composableBuilder(column: $table.metricKey, builder: (column) => column);

  GeneratedColumn<double> get metricValue => $composableBuilder(
    column: $table.metricValue,
    builder: (column) => column,
  );

  $$RegulatoryRateTablesTableAnnotationComposer get rateTableId {
    final $$RegulatoryRateTablesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.rateTableId,
          referencedTable: $db.regulatoryRateTables,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RegulatoryRateTablesTableAnnotationComposer(
                $db: $db,
                $table: $db.regulatoryRateTables,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$RegulatoryRateValuesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RegulatoryRateValuesTable,
          RegulatoryRateValueRow,
          $$RegulatoryRateValuesTableFilterComposer,
          $$RegulatoryRateValuesTableOrderingComposer,
          $$RegulatoryRateValuesTableAnnotationComposer,
          $$RegulatoryRateValuesTableCreateCompanionBuilder,
          $$RegulatoryRateValuesTableUpdateCompanionBuilder,
          (RegulatoryRateValueRow, $$RegulatoryRateValuesTableReferences),
          RegulatoryRateValueRow,
          PrefetchHooks Function({bool rateTableId})
        > {
  $$RegulatoryRateValuesTableTableManager(
    _$AppDatabase db,
    $RegulatoryRateValuesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RegulatoryRateValuesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RegulatoryRateValuesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RegulatoryRateValuesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> rateTableId = const Value.absent(),
                Value<String> metricKey = const Value.absent(),
                Value<double> metricValue = const Value.absent(),
              }) => RegulatoryRateValuesCompanion(
                id: id,
                rateTableId: rateTableId,
                metricKey: metricKey,
                metricValue: metricValue,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int rateTableId,
                required String metricKey,
                required double metricValue,
              }) => RegulatoryRateValuesCompanion.insert(
                id: id,
                rateTableId: rateTableId,
                metricKey: metricKey,
                metricValue: metricValue,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RegulatoryRateValuesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({rateTableId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (rateTableId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.rateTableId,
                                referencedTable:
                                    $$RegulatoryRateValuesTableReferences
                                        ._rateTableIdTable(db),
                                referencedColumn:
                                    $$RegulatoryRateValuesTableReferences
                                        ._rateTableIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RegulatoryRateValuesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RegulatoryRateValuesTable,
      RegulatoryRateValueRow,
      $$RegulatoryRateValuesTableFilterComposer,
      $$RegulatoryRateValuesTableOrderingComposer,
      $$RegulatoryRateValuesTableAnnotationComposer,
      $$RegulatoryRateValuesTableCreateCompanionBuilder,
      $$RegulatoryRateValuesTableUpdateCompanionBuilder,
      (RegulatoryRateValueRow, $$RegulatoryRateValuesTableReferences),
      RegulatoryRateValueRow,
      PrefetchHooks Function({bool rateTableId})
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      required String settingKey,
      required String settingValue,
      Value<DateTime> updatedAt,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String> settingKey,
      Value<String> settingValue,
      Value<DateTime> updatedAt,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSettingRow,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSettingRow,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
          ),
          AppSettingRow,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> settingKey = const Value.absent(),
                Value<String> settingValue = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                settingKey: settingKey,
                settingValue: settingValue,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String settingKey,
                required String settingValue,
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                settingKey: settingKey,
                settingValue: settingValue,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSettingRow,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSettingRow,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingRow>,
      ),
      AppSettingRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$HouseholdProfilesTableTableManager get householdProfiles =>
      $$HouseholdProfilesTableTableManager(_db, _db.householdProfiles);
  $$MembersTableTableManager get members =>
      $$MembersTableTableManager(_db, _db.members);
  $$RegulatoryRateTablesTableTableManager get regulatoryRateTables =>
      $$RegulatoryRateTablesTableTableManager(_db, _db.regulatoryRateTables);
  $$RegulatoryRateValuesTableTableManager get regulatoryRateValues =>
      $$RegulatoryRateValuesTableTableManager(_db, _db.regulatoryRateValues);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
