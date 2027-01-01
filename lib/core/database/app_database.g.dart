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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES household_profiles (id) ON DELETE CASCADE',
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES regulatory_rate_tables (id) ON DELETE CASCADE',
    ),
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

class $AbsLifeTablesTable extends AbsLifeTables
    with TableInfo<$AbsLifeTablesTable, AbsLifeTableRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AbsLifeTablesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tableVersionMeta = const VerificationMeta(
    'tableVersion',
  );
  @override
  late final GeneratedColumn<String> tableVersion = GeneratedColumn<String>(
    'table_version',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 40,
    ),
    type: DriftSqlType.string,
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
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
    'age',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lxMeta = const VerificationMeta('lx');
  @override
  late final GeneratedColumn<double> lx = GeneratedColumn<double>(
    'lx',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qxMeta = const VerificationMeta('qx');
  @override
  late final GeneratedColumn<double> qx = GeneratedColumn<double>(
    'qx',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exMeta = const VerificationMeta('ex');
  @override
  late final GeneratedColumn<double> ex = GeneratedColumn<double>(
    'ex',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tableVersion,
    biologicalSex,
    age,
    lx,
    qx,
    ex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'abs_life_tables';
  @override
  VerificationContext validateIntegrity(
    Insertable<AbsLifeTableRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('table_version')) {
      context.handle(
        _tableVersionMeta,
        tableVersion.isAcceptableOrUnknown(
          data['table_version']!,
          _tableVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tableVersionMeta);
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
    if (data.containsKey('age')) {
      context.handle(
        _ageMeta,
        age.isAcceptableOrUnknown(data['age']!, _ageMeta),
      );
    } else if (isInserting) {
      context.missing(_ageMeta);
    }
    if (data.containsKey('lx')) {
      context.handle(_lxMeta, lx.isAcceptableOrUnknown(data['lx']!, _lxMeta));
    } else if (isInserting) {
      context.missing(_lxMeta);
    }
    if (data.containsKey('qx')) {
      context.handle(_qxMeta, qx.isAcceptableOrUnknown(data['qx']!, _qxMeta));
    } else if (isInserting) {
      context.missing(_qxMeta);
    }
    if (data.containsKey('ex')) {
      context.handle(_exMeta, ex.isAcceptableOrUnknown(data['ex']!, _exMeta));
    } else if (isInserting) {
      context.missing(_exMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {tableVersion, biologicalSex, age},
  ];
  @override
  AbsLifeTableRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AbsLifeTableRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      tableVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}table_version'],
      )!,
      biologicalSex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}biological_sex'],
      )!,
      age: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age'],
      )!,
      lx: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lx'],
      )!,
      qx: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qx'],
      )!,
      ex: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ex'],
      )!,
    );
  }

  @override
  $AbsLifeTablesTable createAlias(String alias) {
    return $AbsLifeTablesTable(attachedDatabase, alias);
  }
}

class AbsLifeTableRow extends DataClass implements Insertable<AbsLifeTableRow> {
  final int id;
  final String tableVersion;
  final String biologicalSex;
  final int age;
  final double lx;
  final double qx;
  final double ex;
  const AbsLifeTableRow({
    required this.id,
    required this.tableVersion,
    required this.biologicalSex,
    required this.age,
    required this.lx,
    required this.qx,
    required this.ex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['table_version'] = Variable<String>(tableVersion);
    map['biological_sex'] = Variable<String>(biologicalSex);
    map['age'] = Variable<int>(age);
    map['lx'] = Variable<double>(lx);
    map['qx'] = Variable<double>(qx);
    map['ex'] = Variable<double>(ex);
    return map;
  }

  AbsLifeTablesCompanion toCompanion(bool nullToAbsent) {
    return AbsLifeTablesCompanion(
      id: Value(id),
      tableVersion: Value(tableVersion),
      biologicalSex: Value(biologicalSex),
      age: Value(age),
      lx: Value(lx),
      qx: Value(qx),
      ex: Value(ex),
    );
  }

  factory AbsLifeTableRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AbsLifeTableRow(
      id: serializer.fromJson<int>(json['id']),
      tableVersion: serializer.fromJson<String>(json['tableVersion']),
      biologicalSex: serializer.fromJson<String>(json['biologicalSex']),
      age: serializer.fromJson<int>(json['age']),
      lx: serializer.fromJson<double>(json['lx']),
      qx: serializer.fromJson<double>(json['qx']),
      ex: serializer.fromJson<double>(json['ex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tableVersion': serializer.toJson<String>(tableVersion),
      'biologicalSex': serializer.toJson<String>(biologicalSex),
      'age': serializer.toJson<int>(age),
      'lx': serializer.toJson<double>(lx),
      'qx': serializer.toJson<double>(qx),
      'ex': serializer.toJson<double>(ex),
    };
  }

  AbsLifeTableRow copyWith({
    int? id,
    String? tableVersion,
    String? biologicalSex,
    int? age,
    double? lx,
    double? qx,
    double? ex,
  }) => AbsLifeTableRow(
    id: id ?? this.id,
    tableVersion: tableVersion ?? this.tableVersion,
    biologicalSex: biologicalSex ?? this.biologicalSex,
    age: age ?? this.age,
    lx: lx ?? this.lx,
    qx: qx ?? this.qx,
    ex: ex ?? this.ex,
  );
  AbsLifeTableRow copyWithCompanion(AbsLifeTablesCompanion data) {
    return AbsLifeTableRow(
      id: data.id.present ? data.id.value : this.id,
      tableVersion: data.tableVersion.present
          ? data.tableVersion.value
          : this.tableVersion,
      biologicalSex: data.biologicalSex.present
          ? data.biologicalSex.value
          : this.biologicalSex,
      age: data.age.present ? data.age.value : this.age,
      lx: data.lx.present ? data.lx.value : this.lx,
      qx: data.qx.present ? data.qx.value : this.qx,
      ex: data.ex.present ? data.ex.value : this.ex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AbsLifeTableRow(')
          ..write('id: $id, ')
          ..write('tableVersion: $tableVersion, ')
          ..write('biologicalSex: $biologicalSex, ')
          ..write('age: $age, ')
          ..write('lx: $lx, ')
          ..write('qx: $qx, ')
          ..write('ex: $ex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, tableVersion, biologicalSex, age, lx, qx, ex);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AbsLifeTableRow &&
          other.id == this.id &&
          other.tableVersion == this.tableVersion &&
          other.biologicalSex == this.biologicalSex &&
          other.age == this.age &&
          other.lx == this.lx &&
          other.qx == this.qx &&
          other.ex == this.ex);
}

class AbsLifeTablesCompanion extends UpdateCompanion<AbsLifeTableRow> {
  final Value<int> id;
  final Value<String> tableVersion;
  final Value<String> biologicalSex;
  final Value<int> age;
  final Value<double> lx;
  final Value<double> qx;
  final Value<double> ex;
  const AbsLifeTablesCompanion({
    this.id = const Value.absent(),
    this.tableVersion = const Value.absent(),
    this.biologicalSex = const Value.absent(),
    this.age = const Value.absent(),
    this.lx = const Value.absent(),
    this.qx = const Value.absent(),
    this.ex = const Value.absent(),
  });
  AbsLifeTablesCompanion.insert({
    this.id = const Value.absent(),
    required String tableVersion,
    required String biologicalSex,
    required int age,
    required double lx,
    required double qx,
    required double ex,
  }) : tableVersion = Value(tableVersion),
       biologicalSex = Value(biologicalSex),
       age = Value(age),
       lx = Value(lx),
       qx = Value(qx),
       ex = Value(ex);
  static Insertable<AbsLifeTableRow> custom({
    Expression<int>? id,
    Expression<String>? tableVersion,
    Expression<String>? biologicalSex,
    Expression<int>? age,
    Expression<double>? lx,
    Expression<double>? qx,
    Expression<double>? ex,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tableVersion != null) 'table_version': tableVersion,
      if (biologicalSex != null) 'biological_sex': biologicalSex,
      if (age != null) 'age': age,
      if (lx != null) 'lx': lx,
      if (qx != null) 'qx': qx,
      if (ex != null) 'ex': ex,
    });
  }

  AbsLifeTablesCompanion copyWith({
    Value<int>? id,
    Value<String>? tableVersion,
    Value<String>? biologicalSex,
    Value<int>? age,
    Value<double>? lx,
    Value<double>? qx,
    Value<double>? ex,
  }) {
    return AbsLifeTablesCompanion(
      id: id ?? this.id,
      tableVersion: tableVersion ?? this.tableVersion,
      biologicalSex: biologicalSex ?? this.biologicalSex,
      age: age ?? this.age,
      lx: lx ?? this.lx,
      qx: qx ?? this.qx,
      ex: ex ?? this.ex,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tableVersion.present) {
      map['table_version'] = Variable<String>(tableVersion.value);
    }
    if (biologicalSex.present) {
      map['biological_sex'] = Variable<String>(biologicalSex.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (lx.present) {
      map['lx'] = Variable<double>(lx.value);
    }
    if (qx.present) {
      map['qx'] = Variable<double>(qx.value);
    }
    if (ex.present) {
      map['ex'] = Variable<double>(ex.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AbsLifeTablesCompanion(')
          ..write('id: $id, ')
          ..write('tableVersion: $tableVersion, ')
          ..write('biologicalSex: $biologicalSex, ')
          ..write('age: $age, ')
          ..write('lx: $lx, ')
          ..write('qx: $qx, ')
          ..write('ex: $ex')
          ..write(')'))
        .toString();
  }
}

class $LongevityAssessmentsTable extends LongevityAssessments
    with TableInfo<$LongevityAssessmentsTable, LongevityAssessmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LongevityAssessmentsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<int> memberId = GeneratedColumn<int>(
    'member_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES members (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentAgeMeta = const VerificationMeta(
    'currentAge',
  );
  @override
  late final GeneratedColumn<int> currentAge = GeneratedColumn<int>(
    'current_age',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _tableVersionMeta = const VerificationMeta(
    'tableVersion',
  );
  @override
  late final GeneratedColumn<String> tableVersion = GeneratedColumn<String>(
    'table_version',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 40,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baselineExpectancyYearsMeta =
      const VerificationMeta('baselineExpectancyYears');
  @override
  late final GeneratedColumn<double> baselineExpectancyYears =
      GeneratedColumn<double>(
        'baseline_expectancy_years',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _totalAdjustmentYearsMeta =
      const VerificationMeta('totalAdjustmentYears');
  @override
  late final GeneratedColumn<double> totalAdjustmentYears =
      GeneratedColumn<double>(
        'total_adjustment_years',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _adjustedExpectancyYearsMeta =
      const VerificationMeta('adjustedExpectancyYears');
  @override
  late final GeneratedColumn<double> adjustedExpectancyYears =
      GeneratedColumn<double>(
        'adjusted_expectancy_years',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _selectedPercentileMeta =
      const VerificationMeta('selectedPercentile');
  @override
  late final GeneratedColumn<int> selectedPercentile = GeneratedColumn<int>(
    'selected_percentile',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planningHorizonAgeMeta =
      const VerificationMeta('planningHorizonAge');
  @override
  late final GeneratedColumn<double> planningHorizonAge =
      GeneratedColumn<double>(
        'planning_horizon_age',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _customHorizonAgeMeta = const VerificationMeta(
    'customHorizonAge',
  );
  @override
  late final GeneratedColumn<double> customHorizonAge = GeneratedColumn<double>(
    'custom_horizon_age',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _assessedAtMeta = const VerificationMeta(
    'assessedAt',
  );
  @override
  late final GeneratedColumn<DateTime> assessedAt = GeneratedColumn<DateTime>(
    'assessed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    memberId,
    label,
    currentAge,
    biologicalSex,
    tableVersion,
    baselineExpectancyYears,
    totalAdjustmentYears,
    adjustedExpectancyYears,
    selectedPercentile,
    planningHorizonAge,
    customHorizonAge,
    assessedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'longevity_assessments';
  @override
  VerificationContext validateIntegrity(
    Insertable<LongevityAssessmentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('current_age')) {
      context.handle(
        _currentAgeMeta,
        currentAge.isAcceptableOrUnknown(data['current_age']!, _currentAgeMeta),
      );
    } else if (isInserting) {
      context.missing(_currentAgeMeta);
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
    if (data.containsKey('table_version')) {
      context.handle(
        _tableVersionMeta,
        tableVersion.isAcceptableOrUnknown(
          data['table_version']!,
          _tableVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tableVersionMeta);
    }
    if (data.containsKey('baseline_expectancy_years')) {
      context.handle(
        _baselineExpectancyYearsMeta,
        baselineExpectancyYears.isAcceptableOrUnknown(
          data['baseline_expectancy_years']!,
          _baselineExpectancyYearsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baselineExpectancyYearsMeta);
    }
    if (data.containsKey('total_adjustment_years')) {
      context.handle(
        _totalAdjustmentYearsMeta,
        totalAdjustmentYears.isAcceptableOrUnknown(
          data['total_adjustment_years']!,
          _totalAdjustmentYearsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalAdjustmentYearsMeta);
    }
    if (data.containsKey('adjusted_expectancy_years')) {
      context.handle(
        _adjustedExpectancyYearsMeta,
        adjustedExpectancyYears.isAcceptableOrUnknown(
          data['adjusted_expectancy_years']!,
          _adjustedExpectancyYearsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_adjustedExpectancyYearsMeta);
    }
    if (data.containsKey('selected_percentile')) {
      context.handle(
        _selectedPercentileMeta,
        selectedPercentile.isAcceptableOrUnknown(
          data['selected_percentile']!,
          _selectedPercentileMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_selectedPercentileMeta);
    }
    if (data.containsKey('planning_horizon_age')) {
      context.handle(
        _planningHorizonAgeMeta,
        planningHorizonAge.isAcceptableOrUnknown(
          data['planning_horizon_age']!,
          _planningHorizonAgeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_planningHorizonAgeMeta);
    }
    if (data.containsKey('custom_horizon_age')) {
      context.handle(
        _customHorizonAgeMeta,
        customHorizonAge.isAcceptableOrUnknown(
          data['custom_horizon_age']!,
          _customHorizonAgeMeta,
        ),
      );
    }
    if (data.containsKey('assessed_at')) {
      context.handle(
        _assessedAtMeta,
        assessedAt.isAcceptableOrUnknown(data['assessed_at']!, _assessedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LongevityAssessmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LongevityAssessmentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}member_id'],
      ),
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      currentAge: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_age'],
      )!,
      biologicalSex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}biological_sex'],
      )!,
      tableVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}table_version'],
      )!,
      baselineExpectancyYears: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}baseline_expectancy_years'],
      )!,
      totalAdjustmentYears: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_adjustment_years'],
      )!,
      adjustedExpectancyYears: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}adjusted_expectancy_years'],
      )!,
      selectedPercentile: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selected_percentile'],
      )!,
      planningHorizonAge: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}planning_horizon_age'],
      )!,
      customHorizonAge: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}custom_horizon_age'],
      ),
      assessedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}assessed_at'],
      )!,
    );
  }

  @override
  $LongevityAssessmentsTable createAlias(String alias) {
    return $LongevityAssessmentsTable(attachedDatabase, alias);
  }
}

class LongevityAssessmentRow extends DataClass
    implements Insertable<LongevityAssessmentRow> {
  final int id;
  final int? memberId;
  final String label;
  final int currentAge;
  final String biologicalSex;
  final String tableVersion;
  final double baselineExpectancyYears;
  final double totalAdjustmentYears;
  final double adjustedExpectancyYears;
  final int selectedPercentile;
  final double planningHorizonAge;
  final double? customHorizonAge;
  final DateTime assessedAt;
  const LongevityAssessmentRow({
    required this.id,
    this.memberId,
    required this.label,
    required this.currentAge,
    required this.biologicalSex,
    required this.tableVersion,
    required this.baselineExpectancyYears,
    required this.totalAdjustmentYears,
    required this.adjustedExpectancyYears,
    required this.selectedPercentile,
    required this.planningHorizonAge,
    this.customHorizonAge,
    required this.assessedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || memberId != null) {
      map['member_id'] = Variable<int>(memberId);
    }
    map['label'] = Variable<String>(label);
    map['current_age'] = Variable<int>(currentAge);
    map['biological_sex'] = Variable<String>(biologicalSex);
    map['table_version'] = Variable<String>(tableVersion);
    map['baseline_expectancy_years'] = Variable<double>(
      baselineExpectancyYears,
    );
    map['total_adjustment_years'] = Variable<double>(totalAdjustmentYears);
    map['adjusted_expectancy_years'] = Variable<double>(
      adjustedExpectancyYears,
    );
    map['selected_percentile'] = Variable<int>(selectedPercentile);
    map['planning_horizon_age'] = Variable<double>(planningHorizonAge);
    if (!nullToAbsent || customHorizonAge != null) {
      map['custom_horizon_age'] = Variable<double>(customHorizonAge);
    }
    map['assessed_at'] = Variable<DateTime>(assessedAt);
    return map;
  }

  LongevityAssessmentsCompanion toCompanion(bool nullToAbsent) {
    return LongevityAssessmentsCompanion(
      id: Value(id),
      memberId: memberId == null && nullToAbsent
          ? const Value.absent()
          : Value(memberId),
      label: Value(label),
      currentAge: Value(currentAge),
      biologicalSex: Value(biologicalSex),
      tableVersion: Value(tableVersion),
      baselineExpectancyYears: Value(baselineExpectancyYears),
      totalAdjustmentYears: Value(totalAdjustmentYears),
      adjustedExpectancyYears: Value(adjustedExpectancyYears),
      selectedPercentile: Value(selectedPercentile),
      planningHorizonAge: Value(planningHorizonAge),
      customHorizonAge: customHorizonAge == null && nullToAbsent
          ? const Value.absent()
          : Value(customHorizonAge),
      assessedAt: Value(assessedAt),
    );
  }

  factory LongevityAssessmentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LongevityAssessmentRow(
      id: serializer.fromJson<int>(json['id']),
      memberId: serializer.fromJson<int?>(json['memberId']),
      label: serializer.fromJson<String>(json['label']),
      currentAge: serializer.fromJson<int>(json['currentAge']),
      biologicalSex: serializer.fromJson<String>(json['biologicalSex']),
      tableVersion: serializer.fromJson<String>(json['tableVersion']),
      baselineExpectancyYears: serializer.fromJson<double>(
        json['baselineExpectancyYears'],
      ),
      totalAdjustmentYears: serializer.fromJson<double>(
        json['totalAdjustmentYears'],
      ),
      adjustedExpectancyYears: serializer.fromJson<double>(
        json['adjustedExpectancyYears'],
      ),
      selectedPercentile: serializer.fromJson<int>(json['selectedPercentile']),
      planningHorizonAge: serializer.fromJson<double>(
        json['planningHorizonAge'],
      ),
      customHorizonAge: serializer.fromJson<double?>(json['customHorizonAge']),
      assessedAt: serializer.fromJson<DateTime>(json['assessedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'memberId': serializer.toJson<int?>(memberId),
      'label': serializer.toJson<String>(label),
      'currentAge': serializer.toJson<int>(currentAge),
      'biologicalSex': serializer.toJson<String>(biologicalSex),
      'tableVersion': serializer.toJson<String>(tableVersion),
      'baselineExpectancyYears': serializer.toJson<double>(
        baselineExpectancyYears,
      ),
      'totalAdjustmentYears': serializer.toJson<double>(totalAdjustmentYears),
      'adjustedExpectancyYears': serializer.toJson<double>(
        adjustedExpectancyYears,
      ),
      'selectedPercentile': serializer.toJson<int>(selectedPercentile),
      'planningHorizonAge': serializer.toJson<double>(planningHorizonAge),
      'customHorizonAge': serializer.toJson<double?>(customHorizonAge),
      'assessedAt': serializer.toJson<DateTime>(assessedAt),
    };
  }

  LongevityAssessmentRow copyWith({
    int? id,
    Value<int?> memberId = const Value.absent(),
    String? label,
    int? currentAge,
    String? biologicalSex,
    String? tableVersion,
    double? baselineExpectancyYears,
    double? totalAdjustmentYears,
    double? adjustedExpectancyYears,
    int? selectedPercentile,
    double? planningHorizonAge,
    Value<double?> customHorizonAge = const Value.absent(),
    DateTime? assessedAt,
  }) => LongevityAssessmentRow(
    id: id ?? this.id,
    memberId: memberId.present ? memberId.value : this.memberId,
    label: label ?? this.label,
    currentAge: currentAge ?? this.currentAge,
    biologicalSex: biologicalSex ?? this.biologicalSex,
    tableVersion: tableVersion ?? this.tableVersion,
    baselineExpectancyYears:
        baselineExpectancyYears ?? this.baselineExpectancyYears,
    totalAdjustmentYears: totalAdjustmentYears ?? this.totalAdjustmentYears,
    adjustedExpectancyYears:
        adjustedExpectancyYears ?? this.adjustedExpectancyYears,
    selectedPercentile: selectedPercentile ?? this.selectedPercentile,
    planningHorizonAge: planningHorizonAge ?? this.planningHorizonAge,
    customHorizonAge: customHorizonAge.present
        ? customHorizonAge.value
        : this.customHorizonAge,
    assessedAt: assessedAt ?? this.assessedAt,
  );
  LongevityAssessmentRow copyWithCompanion(LongevityAssessmentsCompanion data) {
    return LongevityAssessmentRow(
      id: data.id.present ? data.id.value : this.id,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      label: data.label.present ? data.label.value : this.label,
      currentAge: data.currentAge.present
          ? data.currentAge.value
          : this.currentAge,
      biologicalSex: data.biologicalSex.present
          ? data.biologicalSex.value
          : this.biologicalSex,
      tableVersion: data.tableVersion.present
          ? data.tableVersion.value
          : this.tableVersion,
      baselineExpectancyYears: data.baselineExpectancyYears.present
          ? data.baselineExpectancyYears.value
          : this.baselineExpectancyYears,
      totalAdjustmentYears: data.totalAdjustmentYears.present
          ? data.totalAdjustmentYears.value
          : this.totalAdjustmentYears,
      adjustedExpectancyYears: data.adjustedExpectancyYears.present
          ? data.adjustedExpectancyYears.value
          : this.adjustedExpectancyYears,
      selectedPercentile: data.selectedPercentile.present
          ? data.selectedPercentile.value
          : this.selectedPercentile,
      planningHorizonAge: data.planningHorizonAge.present
          ? data.planningHorizonAge.value
          : this.planningHorizonAge,
      customHorizonAge: data.customHorizonAge.present
          ? data.customHorizonAge.value
          : this.customHorizonAge,
      assessedAt: data.assessedAt.present
          ? data.assessedAt.value
          : this.assessedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LongevityAssessmentRow(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('label: $label, ')
          ..write('currentAge: $currentAge, ')
          ..write('biologicalSex: $biologicalSex, ')
          ..write('tableVersion: $tableVersion, ')
          ..write('baselineExpectancyYears: $baselineExpectancyYears, ')
          ..write('totalAdjustmentYears: $totalAdjustmentYears, ')
          ..write('adjustedExpectancyYears: $adjustedExpectancyYears, ')
          ..write('selectedPercentile: $selectedPercentile, ')
          ..write('planningHorizonAge: $planningHorizonAge, ')
          ..write('customHorizonAge: $customHorizonAge, ')
          ..write('assessedAt: $assessedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    memberId,
    label,
    currentAge,
    biologicalSex,
    tableVersion,
    baselineExpectancyYears,
    totalAdjustmentYears,
    adjustedExpectancyYears,
    selectedPercentile,
    planningHorizonAge,
    customHorizonAge,
    assessedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LongevityAssessmentRow &&
          other.id == this.id &&
          other.memberId == this.memberId &&
          other.label == this.label &&
          other.currentAge == this.currentAge &&
          other.biologicalSex == this.biologicalSex &&
          other.tableVersion == this.tableVersion &&
          other.baselineExpectancyYears == this.baselineExpectancyYears &&
          other.totalAdjustmentYears == this.totalAdjustmentYears &&
          other.adjustedExpectancyYears == this.adjustedExpectancyYears &&
          other.selectedPercentile == this.selectedPercentile &&
          other.planningHorizonAge == this.planningHorizonAge &&
          other.customHorizonAge == this.customHorizonAge &&
          other.assessedAt == this.assessedAt);
}

class LongevityAssessmentsCompanion
    extends UpdateCompanion<LongevityAssessmentRow> {
  final Value<int> id;
  final Value<int?> memberId;
  final Value<String> label;
  final Value<int> currentAge;
  final Value<String> biologicalSex;
  final Value<String> tableVersion;
  final Value<double> baselineExpectancyYears;
  final Value<double> totalAdjustmentYears;
  final Value<double> adjustedExpectancyYears;
  final Value<int> selectedPercentile;
  final Value<double> planningHorizonAge;
  final Value<double?> customHorizonAge;
  final Value<DateTime> assessedAt;
  const LongevityAssessmentsCompanion({
    this.id = const Value.absent(),
    this.memberId = const Value.absent(),
    this.label = const Value.absent(),
    this.currentAge = const Value.absent(),
    this.biologicalSex = const Value.absent(),
    this.tableVersion = const Value.absent(),
    this.baselineExpectancyYears = const Value.absent(),
    this.totalAdjustmentYears = const Value.absent(),
    this.adjustedExpectancyYears = const Value.absent(),
    this.selectedPercentile = const Value.absent(),
    this.planningHorizonAge = const Value.absent(),
    this.customHorizonAge = const Value.absent(),
    this.assessedAt = const Value.absent(),
  });
  LongevityAssessmentsCompanion.insert({
    this.id = const Value.absent(),
    this.memberId = const Value.absent(),
    required String label,
    required int currentAge,
    required String biologicalSex,
    required String tableVersion,
    required double baselineExpectancyYears,
    required double totalAdjustmentYears,
    required double adjustedExpectancyYears,
    required int selectedPercentile,
    required double planningHorizonAge,
    this.customHorizonAge = const Value.absent(),
    this.assessedAt = const Value.absent(),
  }) : label = Value(label),
       currentAge = Value(currentAge),
       biologicalSex = Value(biologicalSex),
       tableVersion = Value(tableVersion),
       baselineExpectancyYears = Value(baselineExpectancyYears),
       totalAdjustmentYears = Value(totalAdjustmentYears),
       adjustedExpectancyYears = Value(adjustedExpectancyYears),
       selectedPercentile = Value(selectedPercentile),
       planningHorizonAge = Value(planningHorizonAge);
  static Insertable<LongevityAssessmentRow> custom({
    Expression<int>? id,
    Expression<int>? memberId,
    Expression<String>? label,
    Expression<int>? currentAge,
    Expression<String>? biologicalSex,
    Expression<String>? tableVersion,
    Expression<double>? baselineExpectancyYears,
    Expression<double>? totalAdjustmentYears,
    Expression<double>? adjustedExpectancyYears,
    Expression<int>? selectedPercentile,
    Expression<double>? planningHorizonAge,
    Expression<double>? customHorizonAge,
    Expression<DateTime>? assessedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (memberId != null) 'member_id': memberId,
      if (label != null) 'label': label,
      if (currentAge != null) 'current_age': currentAge,
      if (biologicalSex != null) 'biological_sex': biologicalSex,
      if (tableVersion != null) 'table_version': tableVersion,
      if (baselineExpectancyYears != null)
        'baseline_expectancy_years': baselineExpectancyYears,
      if (totalAdjustmentYears != null)
        'total_adjustment_years': totalAdjustmentYears,
      if (adjustedExpectancyYears != null)
        'adjusted_expectancy_years': adjustedExpectancyYears,
      if (selectedPercentile != null) 'selected_percentile': selectedPercentile,
      if (planningHorizonAge != null)
        'planning_horizon_age': planningHorizonAge,
      if (customHorizonAge != null) 'custom_horizon_age': customHorizonAge,
      if (assessedAt != null) 'assessed_at': assessedAt,
    });
  }

  LongevityAssessmentsCompanion copyWith({
    Value<int>? id,
    Value<int?>? memberId,
    Value<String>? label,
    Value<int>? currentAge,
    Value<String>? biologicalSex,
    Value<String>? tableVersion,
    Value<double>? baselineExpectancyYears,
    Value<double>? totalAdjustmentYears,
    Value<double>? adjustedExpectancyYears,
    Value<int>? selectedPercentile,
    Value<double>? planningHorizonAge,
    Value<double?>? customHorizonAge,
    Value<DateTime>? assessedAt,
  }) {
    return LongevityAssessmentsCompanion(
      id: id ?? this.id,
      memberId: memberId ?? this.memberId,
      label: label ?? this.label,
      currentAge: currentAge ?? this.currentAge,
      biologicalSex: biologicalSex ?? this.biologicalSex,
      tableVersion: tableVersion ?? this.tableVersion,
      baselineExpectancyYears:
          baselineExpectancyYears ?? this.baselineExpectancyYears,
      totalAdjustmentYears: totalAdjustmentYears ?? this.totalAdjustmentYears,
      adjustedExpectancyYears:
          adjustedExpectancyYears ?? this.adjustedExpectancyYears,
      selectedPercentile: selectedPercentile ?? this.selectedPercentile,
      planningHorizonAge: planningHorizonAge ?? this.planningHorizonAge,
      customHorizonAge: customHorizonAge ?? this.customHorizonAge,
      assessedAt: assessedAt ?? this.assessedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<int>(memberId.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (currentAge.present) {
      map['current_age'] = Variable<int>(currentAge.value);
    }
    if (biologicalSex.present) {
      map['biological_sex'] = Variable<String>(biologicalSex.value);
    }
    if (tableVersion.present) {
      map['table_version'] = Variable<String>(tableVersion.value);
    }
    if (baselineExpectancyYears.present) {
      map['baseline_expectancy_years'] = Variable<double>(
        baselineExpectancyYears.value,
      );
    }
    if (totalAdjustmentYears.present) {
      map['total_adjustment_years'] = Variable<double>(
        totalAdjustmentYears.value,
      );
    }
    if (adjustedExpectancyYears.present) {
      map['adjusted_expectancy_years'] = Variable<double>(
        adjustedExpectancyYears.value,
      );
    }
    if (selectedPercentile.present) {
      map['selected_percentile'] = Variable<int>(selectedPercentile.value);
    }
    if (planningHorizonAge.present) {
      map['planning_horizon_age'] = Variable<double>(planningHorizonAge.value);
    }
    if (customHorizonAge.present) {
      map['custom_horizon_age'] = Variable<double>(customHorizonAge.value);
    }
    if (assessedAt.present) {
      map['assessed_at'] = Variable<DateTime>(assessedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LongevityAssessmentsCompanion(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('label: $label, ')
          ..write('currentAge: $currentAge, ')
          ..write('biologicalSex: $biologicalSex, ')
          ..write('tableVersion: $tableVersion, ')
          ..write('baselineExpectancyYears: $baselineExpectancyYears, ')
          ..write('totalAdjustmentYears: $totalAdjustmentYears, ')
          ..write('adjustedExpectancyYears: $adjustedExpectancyYears, ')
          ..write('selectedPercentile: $selectedPercentile, ')
          ..write('planningHorizonAge: $planningHorizonAge, ')
          ..write('customHorizonAge: $customHorizonAge, ')
          ..write('assessedAt: $assessedAt')
          ..write(')'))
        .toString();
  }
}

class $LongevityFactorInputsTable extends LongevityFactorInputs
    with TableInfo<$LongevityFactorInputsTable, LongevityFactorInputRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LongevityFactorInputsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _assessmentIdMeta = const VerificationMeta(
    'assessmentId',
  );
  @override
  late final GeneratedColumn<int> assessmentId = GeneratedColumn<int>(
    'assessment_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES longevity_assessments (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _factorKeyMeta = const VerificationMeta(
    'factorKey',
  );
  @override
  late final GeneratedColumn<String> factorKey = GeneratedColumn<String>(
    'factor_key',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selectedOptionKeyMeta = const VerificationMeta(
    'selectedOptionKey',
  );
  @override
  late final GeneratedColumn<String> selectedOptionKey =
      GeneratedColumn<String>(
        'selected_option_key',
        aliasedName,
        false,
        additionalChecks: GeneratedColumn.checkTextLength(
          minTextLength: 1,
          maxTextLength: 60,
        ),
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _yearDeltaMeta = const VerificationMeta(
    'yearDelta',
  );
  @override
  late final GeneratedColumn<double> yearDelta = GeneratedColumn<double>(
    'year_delta',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    assessmentId,
    factorKey,
    selectedOptionKey,
    yearDelta,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'longevity_factor_inputs';
  @override
  VerificationContext validateIntegrity(
    Insertable<LongevityFactorInputRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('assessment_id')) {
      context.handle(
        _assessmentIdMeta,
        assessmentId.isAcceptableOrUnknown(
          data['assessment_id']!,
          _assessmentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_assessmentIdMeta);
    }
    if (data.containsKey('factor_key')) {
      context.handle(
        _factorKeyMeta,
        factorKey.isAcceptableOrUnknown(data['factor_key']!, _factorKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_factorKeyMeta);
    }
    if (data.containsKey('selected_option_key')) {
      context.handle(
        _selectedOptionKeyMeta,
        selectedOptionKey.isAcceptableOrUnknown(
          data['selected_option_key']!,
          _selectedOptionKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_selectedOptionKeyMeta);
    }
    if (data.containsKey('year_delta')) {
      context.handle(
        _yearDeltaMeta,
        yearDelta.isAcceptableOrUnknown(data['year_delta']!, _yearDeltaMeta),
      );
    } else if (isInserting) {
      context.missing(_yearDeltaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {assessmentId, factorKey},
  ];
  @override
  LongevityFactorInputRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LongevityFactorInputRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      assessmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}assessment_id'],
      )!,
      factorKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}factor_key'],
      )!,
      selectedOptionKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}selected_option_key'],
      )!,
      yearDelta: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}year_delta'],
      )!,
    );
  }

  @override
  $LongevityFactorInputsTable createAlias(String alias) {
    return $LongevityFactorInputsTable(attachedDatabase, alias);
  }
}

class LongevityFactorInputRow extends DataClass
    implements Insertable<LongevityFactorInputRow> {
  final int id;
  final int assessmentId;
  final String factorKey;
  final String selectedOptionKey;
  final double yearDelta;
  const LongevityFactorInputRow({
    required this.id,
    required this.assessmentId,
    required this.factorKey,
    required this.selectedOptionKey,
    required this.yearDelta,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['assessment_id'] = Variable<int>(assessmentId);
    map['factor_key'] = Variable<String>(factorKey);
    map['selected_option_key'] = Variable<String>(selectedOptionKey);
    map['year_delta'] = Variable<double>(yearDelta);
    return map;
  }

  LongevityFactorInputsCompanion toCompanion(bool nullToAbsent) {
    return LongevityFactorInputsCompanion(
      id: Value(id),
      assessmentId: Value(assessmentId),
      factorKey: Value(factorKey),
      selectedOptionKey: Value(selectedOptionKey),
      yearDelta: Value(yearDelta),
    );
  }

  factory LongevityFactorInputRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LongevityFactorInputRow(
      id: serializer.fromJson<int>(json['id']),
      assessmentId: serializer.fromJson<int>(json['assessmentId']),
      factorKey: serializer.fromJson<String>(json['factorKey']),
      selectedOptionKey: serializer.fromJson<String>(json['selectedOptionKey']),
      yearDelta: serializer.fromJson<double>(json['yearDelta']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'assessmentId': serializer.toJson<int>(assessmentId),
      'factorKey': serializer.toJson<String>(factorKey),
      'selectedOptionKey': serializer.toJson<String>(selectedOptionKey),
      'yearDelta': serializer.toJson<double>(yearDelta),
    };
  }

  LongevityFactorInputRow copyWith({
    int? id,
    int? assessmentId,
    String? factorKey,
    String? selectedOptionKey,
    double? yearDelta,
  }) => LongevityFactorInputRow(
    id: id ?? this.id,
    assessmentId: assessmentId ?? this.assessmentId,
    factorKey: factorKey ?? this.factorKey,
    selectedOptionKey: selectedOptionKey ?? this.selectedOptionKey,
    yearDelta: yearDelta ?? this.yearDelta,
  );
  LongevityFactorInputRow copyWithCompanion(
    LongevityFactorInputsCompanion data,
  ) {
    return LongevityFactorInputRow(
      id: data.id.present ? data.id.value : this.id,
      assessmentId: data.assessmentId.present
          ? data.assessmentId.value
          : this.assessmentId,
      factorKey: data.factorKey.present ? data.factorKey.value : this.factorKey,
      selectedOptionKey: data.selectedOptionKey.present
          ? data.selectedOptionKey.value
          : this.selectedOptionKey,
      yearDelta: data.yearDelta.present ? data.yearDelta.value : this.yearDelta,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LongevityFactorInputRow(')
          ..write('id: $id, ')
          ..write('assessmentId: $assessmentId, ')
          ..write('factorKey: $factorKey, ')
          ..write('selectedOptionKey: $selectedOptionKey, ')
          ..write('yearDelta: $yearDelta')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, assessmentId, factorKey, selectedOptionKey, yearDelta);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LongevityFactorInputRow &&
          other.id == this.id &&
          other.assessmentId == this.assessmentId &&
          other.factorKey == this.factorKey &&
          other.selectedOptionKey == this.selectedOptionKey &&
          other.yearDelta == this.yearDelta);
}

class LongevityFactorInputsCompanion
    extends UpdateCompanion<LongevityFactorInputRow> {
  final Value<int> id;
  final Value<int> assessmentId;
  final Value<String> factorKey;
  final Value<String> selectedOptionKey;
  final Value<double> yearDelta;
  const LongevityFactorInputsCompanion({
    this.id = const Value.absent(),
    this.assessmentId = const Value.absent(),
    this.factorKey = const Value.absent(),
    this.selectedOptionKey = const Value.absent(),
    this.yearDelta = const Value.absent(),
  });
  LongevityFactorInputsCompanion.insert({
    this.id = const Value.absent(),
    required int assessmentId,
    required String factorKey,
    required String selectedOptionKey,
    required double yearDelta,
  }) : assessmentId = Value(assessmentId),
       factorKey = Value(factorKey),
       selectedOptionKey = Value(selectedOptionKey),
       yearDelta = Value(yearDelta);
  static Insertable<LongevityFactorInputRow> custom({
    Expression<int>? id,
    Expression<int>? assessmentId,
    Expression<String>? factorKey,
    Expression<String>? selectedOptionKey,
    Expression<double>? yearDelta,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (assessmentId != null) 'assessment_id': assessmentId,
      if (factorKey != null) 'factor_key': factorKey,
      if (selectedOptionKey != null) 'selected_option_key': selectedOptionKey,
      if (yearDelta != null) 'year_delta': yearDelta,
    });
  }

  LongevityFactorInputsCompanion copyWith({
    Value<int>? id,
    Value<int>? assessmentId,
    Value<String>? factorKey,
    Value<String>? selectedOptionKey,
    Value<double>? yearDelta,
  }) {
    return LongevityFactorInputsCompanion(
      id: id ?? this.id,
      assessmentId: assessmentId ?? this.assessmentId,
      factorKey: factorKey ?? this.factorKey,
      selectedOptionKey: selectedOptionKey ?? this.selectedOptionKey,
      yearDelta: yearDelta ?? this.yearDelta,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (assessmentId.present) {
      map['assessment_id'] = Variable<int>(assessmentId.value);
    }
    if (factorKey.present) {
      map['factor_key'] = Variable<String>(factorKey.value);
    }
    if (selectedOptionKey.present) {
      map['selected_option_key'] = Variable<String>(selectedOptionKey.value);
    }
    if (yearDelta.present) {
      map['year_delta'] = Variable<double>(yearDelta.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LongevityFactorInputsCompanion(')
          ..write('id: $id, ')
          ..write('assessmentId: $assessmentId, ')
          ..write('factorKey: $factorKey, ')
          ..write('selectedOptionKey: $selectedOptionKey, ')
          ..write('yearDelta: $yearDelta')
          ..write(')'))
        .toString();
  }
}

class $AccountsTable extends Accounts
    with TableInfo<$AccountsTable, AccountRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _accountNumberMeta = const VerificationMeta(
    'accountNumber',
  );
  @override
  late final GeneratedColumn<String> accountNumber = GeneratedColumn<String>(
    'account_number',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _accountNameMeta = const VerificationMeta(
    'accountName',
  );
  @override
  late final GeneratedColumn<String> accountName = GeneratedColumn<String>(
    'account_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _institutionMeta = const VerificationMeta(
    'institution',
  );
  @override
  late final GeneratedColumn<String> institution = GeneratedColumn<String>(
    'institution',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('NAB'),
  );
  static const VerificationMeta _accountTypeMeta = const VerificationMeta(
    'accountType',
  );
  @override
  late final GeneratedColumn<String> accountType = GeneratedColumn<String>(
    'account_type',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 30,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('bank'),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isSystemUnknownMeta = const VerificationMeta(
    'isSystemUnknown',
  );
  @override
  late final GeneratedColumn<bool> isSystemUnknown = GeneratedColumn<bool>(
    'is_system_unknown',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_system_unknown" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    accountNumber,
    accountName,
    institution,
    accountType,
    isActive,
    isSystemUnknown,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<AccountRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('account_number')) {
      context.handle(
        _accountNumberMeta,
        accountNumber.isAcceptableOrUnknown(
          data['account_number']!,
          _accountNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountNumberMeta);
    }
    if (data.containsKey('account_name')) {
      context.handle(
        _accountNameMeta,
        accountName.isAcceptableOrUnknown(
          data['account_name']!,
          _accountNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountNameMeta);
    }
    if (data.containsKey('institution')) {
      context.handle(
        _institutionMeta,
        institution.isAcceptableOrUnknown(
          data['institution']!,
          _institutionMeta,
        ),
      );
    }
    if (data.containsKey('account_type')) {
      context.handle(
        _accountTypeMeta,
        accountType.isAcceptableOrUnknown(
          data['account_type']!,
          _accountTypeMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('is_system_unknown')) {
      context.handle(
        _isSystemUnknownMeta,
        isSystemUnknown.isAcceptableOrUnknown(
          data['is_system_unknown']!,
          _isSystemUnknownMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AccountRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AccountRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      accountNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_number'],
      )!,
      accountName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_name'],
      )!,
      institution: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}institution'],
      )!,
      accountType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_type'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      isSystemUnknown: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_system_unknown'],
      )!,
    );
  }

  @override
  $AccountsTable createAlias(String alias) {
    return $AccountsTable(attachedDatabase, alias);
  }
}

class AccountRow extends DataClass implements Insertable<AccountRow> {
  final int id;
  final String accountNumber;
  final String accountName;
  final String institution;
  final String accountType;
  final bool isActive;
  final bool isSystemUnknown;
  const AccountRow({
    required this.id,
    required this.accountNumber,
    required this.accountName,
    required this.institution,
    required this.accountType,
    required this.isActive,
    required this.isSystemUnknown,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['account_number'] = Variable<String>(accountNumber);
    map['account_name'] = Variable<String>(accountName);
    map['institution'] = Variable<String>(institution);
    map['account_type'] = Variable<String>(accountType);
    map['is_active'] = Variable<bool>(isActive);
    map['is_system_unknown'] = Variable<bool>(isSystemUnknown);
    return map;
  }

  AccountsCompanion toCompanion(bool nullToAbsent) {
    return AccountsCompanion(
      id: Value(id),
      accountNumber: Value(accountNumber),
      accountName: Value(accountName),
      institution: Value(institution),
      accountType: Value(accountType),
      isActive: Value(isActive),
      isSystemUnknown: Value(isSystemUnknown),
    );
  }

  factory AccountRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AccountRow(
      id: serializer.fromJson<int>(json['id']),
      accountNumber: serializer.fromJson<String>(json['accountNumber']),
      accountName: serializer.fromJson<String>(json['accountName']),
      institution: serializer.fromJson<String>(json['institution']),
      accountType: serializer.fromJson<String>(json['accountType']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      isSystemUnknown: serializer.fromJson<bool>(json['isSystemUnknown']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'accountNumber': serializer.toJson<String>(accountNumber),
      'accountName': serializer.toJson<String>(accountName),
      'institution': serializer.toJson<String>(institution),
      'accountType': serializer.toJson<String>(accountType),
      'isActive': serializer.toJson<bool>(isActive),
      'isSystemUnknown': serializer.toJson<bool>(isSystemUnknown),
    };
  }

  AccountRow copyWith({
    int? id,
    String? accountNumber,
    String? accountName,
    String? institution,
    String? accountType,
    bool? isActive,
    bool? isSystemUnknown,
  }) => AccountRow(
    id: id ?? this.id,
    accountNumber: accountNumber ?? this.accountNumber,
    accountName: accountName ?? this.accountName,
    institution: institution ?? this.institution,
    accountType: accountType ?? this.accountType,
    isActive: isActive ?? this.isActive,
    isSystemUnknown: isSystemUnknown ?? this.isSystemUnknown,
  );
  AccountRow copyWithCompanion(AccountsCompanion data) {
    return AccountRow(
      id: data.id.present ? data.id.value : this.id,
      accountNumber: data.accountNumber.present
          ? data.accountNumber.value
          : this.accountNumber,
      accountName: data.accountName.present
          ? data.accountName.value
          : this.accountName,
      institution: data.institution.present
          ? data.institution.value
          : this.institution,
      accountType: data.accountType.present
          ? data.accountType.value
          : this.accountType,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      isSystemUnknown: data.isSystemUnknown.present
          ? data.isSystemUnknown.value
          : this.isSystemUnknown,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AccountRow(')
          ..write('id: $id, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('accountName: $accountName, ')
          ..write('institution: $institution, ')
          ..write('accountType: $accountType, ')
          ..write('isActive: $isActive, ')
          ..write('isSystemUnknown: $isSystemUnknown')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    accountNumber,
    accountName,
    institution,
    accountType,
    isActive,
    isSystemUnknown,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccountRow &&
          other.id == this.id &&
          other.accountNumber == this.accountNumber &&
          other.accountName == this.accountName &&
          other.institution == this.institution &&
          other.accountType == this.accountType &&
          other.isActive == this.isActive &&
          other.isSystemUnknown == this.isSystemUnknown);
}

class AccountsCompanion extends UpdateCompanion<AccountRow> {
  final Value<int> id;
  final Value<String> accountNumber;
  final Value<String> accountName;
  final Value<String> institution;
  final Value<String> accountType;
  final Value<bool> isActive;
  final Value<bool> isSystemUnknown;
  const AccountsCompanion({
    this.id = const Value.absent(),
    this.accountNumber = const Value.absent(),
    this.accountName = const Value.absent(),
    this.institution = const Value.absent(),
    this.accountType = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isSystemUnknown = const Value.absent(),
  });
  AccountsCompanion.insert({
    this.id = const Value.absent(),
    required String accountNumber,
    required String accountName,
    this.institution = const Value.absent(),
    this.accountType = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isSystemUnknown = const Value.absent(),
  }) : accountNumber = Value(accountNumber),
       accountName = Value(accountName);
  static Insertable<AccountRow> custom({
    Expression<int>? id,
    Expression<String>? accountNumber,
    Expression<String>? accountName,
    Expression<String>? institution,
    Expression<String>? accountType,
    Expression<bool>? isActive,
    Expression<bool>? isSystemUnknown,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountNumber != null) 'account_number': accountNumber,
      if (accountName != null) 'account_name': accountName,
      if (institution != null) 'institution': institution,
      if (accountType != null) 'account_type': accountType,
      if (isActive != null) 'is_active': isActive,
      if (isSystemUnknown != null) 'is_system_unknown': isSystemUnknown,
    });
  }

  AccountsCompanion copyWith({
    Value<int>? id,
    Value<String>? accountNumber,
    Value<String>? accountName,
    Value<String>? institution,
    Value<String>? accountType,
    Value<bool>? isActive,
    Value<bool>? isSystemUnknown,
  }) {
    return AccountsCompanion(
      id: id ?? this.id,
      accountNumber: accountNumber ?? this.accountNumber,
      accountName: accountName ?? this.accountName,
      institution: institution ?? this.institution,
      accountType: accountType ?? this.accountType,
      isActive: isActive ?? this.isActive,
      isSystemUnknown: isSystemUnknown ?? this.isSystemUnknown,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (accountNumber.present) {
      map['account_number'] = Variable<String>(accountNumber.value);
    }
    if (accountName.present) {
      map['account_name'] = Variable<String>(accountName.value);
    }
    if (institution.present) {
      map['institution'] = Variable<String>(institution.value);
    }
    if (accountType.present) {
      map['account_type'] = Variable<String>(accountType.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (isSystemUnknown.present) {
      map['is_system_unknown'] = Variable<bool>(isSystemUnknown.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsCompanion(')
          ..write('id: $id, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('accountName: $accountName, ')
          ..write('institution: $institution, ')
          ..write('accountType: $accountType, ')
          ..write('isActive: $isActive, ')
          ..write('isSystemUnknown: $isSystemUnknown')
          ..write(')'))
        .toString();
  }
}

class $SuppliersTable extends Suppliers
    with TableInfo<$SuppliersTable, SupplierRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SuppliersTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 140,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _isSystemUnknownMeta = const VerificationMeta(
    'isSystemUnknown',
  );
  @override
  late final GeneratedColumn<bool> isSystemUnknown = GeneratedColumn<bool>(
    'is_system_unknown',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_system_unknown" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, isSystemUnknown];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'suppliers';
  @override
  VerificationContext validateIntegrity(
    Insertable<SupplierRow> instance, {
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
    if (data.containsKey('is_system_unknown')) {
      context.handle(
        _isSystemUnknownMeta,
        isSystemUnknown.isAcceptableOrUnknown(
          data['is_system_unknown']!,
          _isSystemUnknownMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SupplierRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SupplierRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isSystemUnknown: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_system_unknown'],
      )!,
    );
  }

  @override
  $SuppliersTable createAlias(String alias) {
    return $SuppliersTable(attachedDatabase, alias);
  }
}

class SupplierRow extends DataClass implements Insertable<SupplierRow> {
  final int id;
  final String name;
  final bool isSystemUnknown;
  const SupplierRow({
    required this.id,
    required this.name,
    required this.isSystemUnknown,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['is_system_unknown'] = Variable<bool>(isSystemUnknown);
    return map;
  }

  SuppliersCompanion toCompanion(bool nullToAbsent) {
    return SuppliersCompanion(
      id: Value(id),
      name: Value(name),
      isSystemUnknown: Value(isSystemUnknown),
    );
  }

  factory SupplierRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SupplierRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isSystemUnknown: serializer.fromJson<bool>(json['isSystemUnknown']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'isSystemUnknown': serializer.toJson<bool>(isSystemUnknown),
    };
  }

  SupplierRow copyWith({int? id, String? name, bool? isSystemUnknown}) =>
      SupplierRow(
        id: id ?? this.id,
        name: name ?? this.name,
        isSystemUnknown: isSystemUnknown ?? this.isSystemUnknown,
      );
  SupplierRow copyWithCompanion(SuppliersCompanion data) {
    return SupplierRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isSystemUnknown: data.isSystemUnknown.present
          ? data.isSystemUnknown.value
          : this.isSystemUnknown,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SupplierRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isSystemUnknown: $isSystemUnknown')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, isSystemUnknown);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SupplierRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.isSystemUnknown == this.isSystemUnknown);
}

class SuppliersCompanion extends UpdateCompanion<SupplierRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<bool> isSystemUnknown;
  const SuppliersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isSystemUnknown = const Value.absent(),
  });
  SuppliersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.isSystemUnknown = const Value.absent(),
  }) : name = Value(name);
  static Insertable<SupplierRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<bool>? isSystemUnknown,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isSystemUnknown != null) 'is_system_unknown': isSystemUnknown,
    });
  }

  SuppliersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<bool>? isSystemUnknown,
  }) {
    return SuppliersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isSystemUnknown: isSystemUnknown ?? this.isSystemUnknown,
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
    if (isSystemUnknown.present) {
      map['is_system_unknown'] = Variable<bool>(isSystemUnknown.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SuppliersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isSystemUnknown: $isSystemUnknown')
          ..write(')'))
        .toString();
  }
}

class $ProvidersTable extends Providers
    with TableInfo<$ProvidersTable, ProviderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProvidersTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 140,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'providers';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProviderRow> instance, {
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProviderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProviderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $ProvidersTable createAlias(String alias) {
    return $ProvidersTable(attachedDatabase, alias);
  }
}

class ProviderRow extends DataClass implements Insertable<ProviderRow> {
  final int id;
  final String name;
  const ProviderRow({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  ProvidersCompanion toCompanion(bool nullToAbsent) {
    return ProvidersCompanion(id: Value(id), name: Value(name));
  }

  factory ProviderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProviderRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  ProviderRow copyWith({int? id, String? name}) =>
      ProviderRow(id: id ?? this.id, name: name ?? this.name);
  ProviderRow copyWithCompanion(ProvidersCompanion data) {
    return ProviderRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProviderRow(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProviderRow && other.id == this.id && other.name == this.name);
}

class ProvidersCompanion extends UpdateCompanion<ProviderRow> {
  final Value<int> id;
  final Value<String> name;
  const ProvidersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  ProvidersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<ProviderRow> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  ProvidersCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return ProvidersCompanion(id: id ?? this.id, name: name ?? this.name);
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProvidersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $ServicesTable extends Services
    with TableInfo<$ServicesTable, ServiceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServicesTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 160,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _isCashMeta = const VerificationMeta('isCash');
  @override
  late final GeneratedColumn<bool> isCash = GeneratedColumn<bool>(
    'is_cash',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_cash" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isInvestmentMeta = const VerificationMeta(
    'isInvestment',
  );
  @override
  late final GeneratedColumn<bool> isInvestment = GeneratedColumn<bool>(
    'is_investment',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_investment" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isTaxMeta = const VerificationMeta('isTax');
  @override
  late final GeneratedColumn<bool> isTax = GeneratedColumn<bool>(
    'is_tax',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_tax" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDiscretionaryMeta = const VerificationMeta(
    'isDiscretionary',
  );
  @override
  late final GeneratedColumn<bool> isDiscretionary = GeneratedColumn<bool>(
    'is_discretionary',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_discretionary" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSystemUnknownMeta = const VerificationMeta(
    'isSystemUnknown',
  );
  @override
  late final GeneratedColumn<bool> isSystemUnknown = GeneratedColumn<bool>(
    'is_system_unknown',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_system_unknown" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    isCash,
    isInvestment,
    isTax,
    isDiscretionary,
    notes,
    isSystemUnknown,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'services';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServiceRow> instance, {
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
    if (data.containsKey('is_cash')) {
      context.handle(
        _isCashMeta,
        isCash.isAcceptableOrUnknown(data['is_cash']!, _isCashMeta),
      );
    }
    if (data.containsKey('is_investment')) {
      context.handle(
        _isInvestmentMeta,
        isInvestment.isAcceptableOrUnknown(
          data['is_investment']!,
          _isInvestmentMeta,
        ),
      );
    }
    if (data.containsKey('is_tax')) {
      context.handle(
        _isTaxMeta,
        isTax.isAcceptableOrUnknown(data['is_tax']!, _isTaxMeta),
      );
    }
    if (data.containsKey('is_discretionary')) {
      context.handle(
        _isDiscretionaryMeta,
        isDiscretionary.isAcceptableOrUnknown(
          data['is_discretionary']!,
          _isDiscretionaryMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_system_unknown')) {
      context.handle(
        _isSystemUnknownMeta,
        isSystemUnknown.isAcceptableOrUnknown(
          data['is_system_unknown']!,
          _isSystemUnknownMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServiceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isCash: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_cash'],
      )!,
      isInvestment: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_investment'],
      )!,
      isTax: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_tax'],
      )!,
      isDiscretionary: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_discretionary'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isSystemUnknown: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_system_unknown'],
      )!,
    );
  }

  @override
  $ServicesTable createAlias(String alias) {
    return $ServicesTable(attachedDatabase, alias);
  }
}

class ServiceRow extends DataClass implements Insertable<ServiceRow> {
  final int id;
  final String name;
  final bool isCash;
  final bool isInvestment;
  final bool isTax;
  final bool isDiscretionary;
  final String? notes;
  final bool isSystemUnknown;
  const ServiceRow({
    required this.id,
    required this.name,
    required this.isCash,
    required this.isInvestment,
    required this.isTax,
    required this.isDiscretionary,
    this.notes,
    required this.isSystemUnknown,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['is_cash'] = Variable<bool>(isCash);
    map['is_investment'] = Variable<bool>(isInvestment);
    map['is_tax'] = Variable<bool>(isTax);
    map['is_discretionary'] = Variable<bool>(isDiscretionary);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_system_unknown'] = Variable<bool>(isSystemUnknown);
    return map;
  }

  ServicesCompanion toCompanion(bool nullToAbsent) {
    return ServicesCompanion(
      id: Value(id),
      name: Value(name),
      isCash: Value(isCash),
      isInvestment: Value(isInvestment),
      isTax: Value(isTax),
      isDiscretionary: Value(isDiscretionary),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isSystemUnknown: Value(isSystemUnknown),
    );
  }

  factory ServiceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isCash: serializer.fromJson<bool>(json['isCash']),
      isInvestment: serializer.fromJson<bool>(json['isInvestment']),
      isTax: serializer.fromJson<bool>(json['isTax']),
      isDiscretionary: serializer.fromJson<bool>(json['isDiscretionary']),
      notes: serializer.fromJson<String?>(json['notes']),
      isSystemUnknown: serializer.fromJson<bool>(json['isSystemUnknown']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'isCash': serializer.toJson<bool>(isCash),
      'isInvestment': serializer.toJson<bool>(isInvestment),
      'isTax': serializer.toJson<bool>(isTax),
      'isDiscretionary': serializer.toJson<bool>(isDiscretionary),
      'notes': serializer.toJson<String?>(notes),
      'isSystemUnknown': serializer.toJson<bool>(isSystemUnknown),
    };
  }

  ServiceRow copyWith({
    int? id,
    String? name,
    bool? isCash,
    bool? isInvestment,
    bool? isTax,
    bool? isDiscretionary,
    Value<String?> notes = const Value.absent(),
    bool? isSystemUnknown,
  }) => ServiceRow(
    id: id ?? this.id,
    name: name ?? this.name,
    isCash: isCash ?? this.isCash,
    isInvestment: isInvestment ?? this.isInvestment,
    isTax: isTax ?? this.isTax,
    isDiscretionary: isDiscretionary ?? this.isDiscretionary,
    notes: notes.present ? notes.value : this.notes,
    isSystemUnknown: isSystemUnknown ?? this.isSystemUnknown,
  );
  ServiceRow copyWithCompanion(ServicesCompanion data) {
    return ServiceRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isCash: data.isCash.present ? data.isCash.value : this.isCash,
      isInvestment: data.isInvestment.present
          ? data.isInvestment.value
          : this.isInvestment,
      isTax: data.isTax.present ? data.isTax.value : this.isTax,
      isDiscretionary: data.isDiscretionary.present
          ? data.isDiscretionary.value
          : this.isDiscretionary,
      notes: data.notes.present ? data.notes.value : this.notes,
      isSystemUnknown: data.isSystemUnknown.present
          ? data.isSystemUnknown.value
          : this.isSystemUnknown,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isCash: $isCash, ')
          ..write('isInvestment: $isInvestment, ')
          ..write('isTax: $isTax, ')
          ..write('isDiscretionary: $isDiscretionary, ')
          ..write('notes: $notes, ')
          ..write('isSystemUnknown: $isSystemUnknown')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    isCash,
    isInvestment,
    isTax,
    isDiscretionary,
    notes,
    isSystemUnknown,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.isCash == this.isCash &&
          other.isInvestment == this.isInvestment &&
          other.isTax == this.isTax &&
          other.isDiscretionary == this.isDiscretionary &&
          other.notes == this.notes &&
          other.isSystemUnknown == this.isSystemUnknown);
}

class ServicesCompanion extends UpdateCompanion<ServiceRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<bool> isCash;
  final Value<bool> isInvestment;
  final Value<bool> isTax;
  final Value<bool> isDiscretionary;
  final Value<String?> notes;
  final Value<bool> isSystemUnknown;
  const ServicesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isCash = const Value.absent(),
    this.isInvestment = const Value.absent(),
    this.isTax = const Value.absent(),
    this.isDiscretionary = const Value.absent(),
    this.notes = const Value.absent(),
    this.isSystemUnknown = const Value.absent(),
  });
  ServicesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.isCash = const Value.absent(),
    this.isInvestment = const Value.absent(),
    this.isTax = const Value.absent(),
    this.isDiscretionary = const Value.absent(),
    this.notes = const Value.absent(),
    this.isSystemUnknown = const Value.absent(),
  }) : name = Value(name);
  static Insertable<ServiceRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<bool>? isCash,
    Expression<bool>? isInvestment,
    Expression<bool>? isTax,
    Expression<bool>? isDiscretionary,
    Expression<String>? notes,
    Expression<bool>? isSystemUnknown,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isCash != null) 'is_cash': isCash,
      if (isInvestment != null) 'is_investment': isInvestment,
      if (isTax != null) 'is_tax': isTax,
      if (isDiscretionary != null) 'is_discretionary': isDiscretionary,
      if (notes != null) 'notes': notes,
      if (isSystemUnknown != null) 'is_system_unknown': isSystemUnknown,
    });
  }

  ServicesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<bool>? isCash,
    Value<bool>? isInvestment,
    Value<bool>? isTax,
    Value<bool>? isDiscretionary,
    Value<String?>? notes,
    Value<bool>? isSystemUnknown,
  }) {
    return ServicesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isCash: isCash ?? this.isCash,
      isInvestment: isInvestment ?? this.isInvestment,
      isTax: isTax ?? this.isTax,
      isDiscretionary: isDiscretionary ?? this.isDiscretionary,
      notes: notes ?? this.notes,
      isSystemUnknown: isSystemUnknown ?? this.isSystemUnknown,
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
    if (isCash.present) {
      map['is_cash'] = Variable<bool>(isCash.value);
    }
    if (isInvestment.present) {
      map['is_investment'] = Variable<bool>(isInvestment.value);
    }
    if (isTax.present) {
      map['is_tax'] = Variable<bool>(isTax.value);
    }
    if (isDiscretionary.present) {
      map['is_discretionary'] = Variable<bool>(isDiscretionary.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isSystemUnknown.present) {
      map['is_system_unknown'] = Variable<bool>(isSystemUnknown.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServicesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isCash: $isCash, ')
          ..write('isInvestment: $isInvestment, ')
          ..write('isTax: $isTax, ')
          ..write('isDiscretionary: $isDiscretionary, ')
          ..write('notes: $notes, ')
          ..write('isSystemUnknown: $isSystemUnknown')
          ..write(')'))
        .toString();
  }
}

class $ProcessingPeriodsTable extends ProcessingPeriods
    with TableInfo<$ProcessingPeriodsTable, ProcessingPeriodRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProcessingPeriodsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('staging'),
  );
  static const VerificationMeta _processedAtMeta = const VerificationMeta(
    'processedAt',
  );
  @override
  late final GeneratedColumn<DateTime> processedAt = GeneratedColumn<DateTime>(
    'processed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _finalisedAtMeta = const VerificationMeta(
    'finalisedAt',
  );
  @override
  late final GeneratedColumn<DateTime> finalisedAt = GeneratedColumn<DateTime>(
    'finalised_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _eomBalancesJsonMeta = const VerificationMeta(
    'eomBalancesJson',
  );
  @override
  late final GeneratedColumn<String> eomBalancesJson = GeneratedColumn<String>(
    'eom_balances_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startDate,
    endDate,
    status,
    processedAt,
    finalisedAt,
    eomBalancesJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'processing_periods';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProcessingPeriodRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('processed_at')) {
      context.handle(
        _processedAtMeta,
        processedAt.isAcceptableOrUnknown(
          data['processed_at']!,
          _processedAtMeta,
        ),
      );
    }
    if (data.containsKey('finalised_at')) {
      context.handle(
        _finalisedAtMeta,
        finalisedAt.isAcceptableOrUnknown(
          data['finalised_at']!,
          _finalisedAtMeta,
        ),
      );
    }
    if (data.containsKey('eom_balances_json')) {
      context.handle(
        _eomBalancesJsonMeta,
        eomBalancesJson.isAcceptableOrUnknown(
          data['eom_balances_json']!,
          _eomBalancesJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {startDate, endDate},
  ];
  @override
  ProcessingPeriodRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProcessingPeriodRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      processedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}processed_at'],
      )!,
      finalisedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}finalised_at'],
      ),
      eomBalancesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eom_balances_json'],
      ),
    );
  }

  @override
  $ProcessingPeriodsTable createAlias(String alias) {
    return $ProcessingPeriodsTable(attachedDatabase, alias);
  }
}

class ProcessingPeriodRow extends DataClass
    implements Insertable<ProcessingPeriodRow> {
  final int id;
  final DateTime startDate;
  final DateTime endDate;
  final String status;
  final DateTime processedAt;
  final DateTime? finalisedAt;
  final String? eomBalancesJson;
  const ProcessingPeriodRow({
    required this.id,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.processedAt,
    this.finalisedAt,
    this.eomBalancesJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    map['status'] = Variable<String>(status);
    map['processed_at'] = Variable<DateTime>(processedAt);
    if (!nullToAbsent || finalisedAt != null) {
      map['finalised_at'] = Variable<DateTime>(finalisedAt);
    }
    if (!nullToAbsent || eomBalancesJson != null) {
      map['eom_balances_json'] = Variable<String>(eomBalancesJson);
    }
    return map;
  }

  ProcessingPeriodsCompanion toCompanion(bool nullToAbsent) {
    return ProcessingPeriodsCompanion(
      id: Value(id),
      startDate: Value(startDate),
      endDate: Value(endDate),
      status: Value(status),
      processedAt: Value(processedAt),
      finalisedAt: finalisedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finalisedAt),
      eomBalancesJson: eomBalancesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(eomBalancesJson),
    );
  }

  factory ProcessingPeriodRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProcessingPeriodRow(
      id: serializer.fromJson<int>(json['id']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      status: serializer.fromJson<String>(json['status']),
      processedAt: serializer.fromJson<DateTime>(json['processedAt']),
      finalisedAt: serializer.fromJson<DateTime?>(json['finalisedAt']),
      eomBalancesJson: serializer.fromJson<String?>(json['eomBalancesJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'status': serializer.toJson<String>(status),
      'processedAt': serializer.toJson<DateTime>(processedAt),
      'finalisedAt': serializer.toJson<DateTime?>(finalisedAt),
      'eomBalancesJson': serializer.toJson<String?>(eomBalancesJson),
    };
  }

  ProcessingPeriodRow copyWith({
    int? id,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    DateTime? processedAt,
    Value<DateTime?> finalisedAt = const Value.absent(),
    Value<String?> eomBalancesJson = const Value.absent(),
  }) => ProcessingPeriodRow(
    id: id ?? this.id,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    status: status ?? this.status,
    processedAt: processedAt ?? this.processedAt,
    finalisedAt: finalisedAt.present ? finalisedAt.value : this.finalisedAt,
    eomBalancesJson: eomBalancesJson.present
        ? eomBalancesJson.value
        : this.eomBalancesJson,
  );
  ProcessingPeriodRow copyWithCompanion(ProcessingPeriodsCompanion data) {
    return ProcessingPeriodRow(
      id: data.id.present ? data.id.value : this.id,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      status: data.status.present ? data.status.value : this.status,
      processedAt: data.processedAt.present
          ? data.processedAt.value
          : this.processedAt,
      finalisedAt: data.finalisedAt.present
          ? data.finalisedAt.value
          : this.finalisedAt,
      eomBalancesJson: data.eomBalancesJson.present
          ? data.eomBalancesJson.value
          : this.eomBalancesJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProcessingPeriodRow(')
          ..write('id: $id, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('processedAt: $processedAt, ')
          ..write('finalisedAt: $finalisedAt, ')
          ..write('eomBalancesJson: $eomBalancesJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startDate,
    endDate,
    status,
    processedAt,
    finalisedAt,
    eomBalancesJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProcessingPeriodRow &&
          other.id == this.id &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.status == this.status &&
          other.processedAt == this.processedAt &&
          other.finalisedAt == this.finalisedAt &&
          other.eomBalancesJson == this.eomBalancesJson);
}

class ProcessingPeriodsCompanion extends UpdateCompanion<ProcessingPeriodRow> {
  final Value<int> id;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<String> status;
  final Value<DateTime> processedAt;
  final Value<DateTime?> finalisedAt;
  final Value<String?> eomBalancesJson;
  const ProcessingPeriodsCompanion({
    this.id = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.processedAt = const Value.absent(),
    this.finalisedAt = const Value.absent(),
    this.eomBalancesJson = const Value.absent(),
  });
  ProcessingPeriodsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startDate,
    required DateTime endDate,
    this.status = const Value.absent(),
    this.processedAt = const Value.absent(),
    this.finalisedAt = const Value.absent(),
    this.eomBalancesJson = const Value.absent(),
  }) : startDate = Value(startDate),
       endDate = Value(endDate);
  static Insertable<ProcessingPeriodRow> custom({
    Expression<int>? id,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? status,
    Expression<DateTime>? processedAt,
    Expression<DateTime>? finalisedAt,
    Expression<String>? eomBalancesJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (status != null) 'status': status,
      if (processedAt != null) 'processed_at': processedAt,
      if (finalisedAt != null) 'finalised_at': finalisedAt,
      if (eomBalancesJson != null) 'eom_balances_json': eomBalancesJson,
    });
  }

  ProcessingPeriodsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<String>? status,
    Value<DateTime>? processedAt,
    Value<DateTime?>? finalisedAt,
    Value<String?>? eomBalancesJson,
  }) {
    return ProcessingPeriodsCompanion(
      id: id ?? this.id,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      processedAt: processedAt ?? this.processedAt,
      finalisedAt: finalisedAt ?? this.finalisedAt,
      eomBalancesJson: eomBalancesJson ?? this.eomBalancesJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (processedAt.present) {
      map['processed_at'] = Variable<DateTime>(processedAt.value);
    }
    if (finalisedAt.present) {
      map['finalised_at'] = Variable<DateTime>(finalisedAt.value);
    }
    if (eomBalancesJson.present) {
      map['eom_balances_json'] = Variable<String>(eomBalancesJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProcessingPeriodsCompanion(')
          ..write('id: $id, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('processedAt: $processedAt, ')
          ..write('finalisedAt: $finalisedAt, ')
          ..write('eomBalancesJson: $eomBalancesJson')
          ..write(')'))
        .toString();
  }
}

class $DropTransactionRulesTable extends DropTransactionRules
    with TableInfo<$DropTransactionRulesTable, DropTransactionRuleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DropTransactionRulesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _transactionTypePatternMeta =
      const VerificationMeta('transactionTypePattern');
  @override
  late final GeneratedColumn<String> transactionTypePattern =
      GeneratedColumn<String>(
        'transaction_type_pattern',
        aliasedName,
        false,
        additionalChecks: GeneratedColumn.checkTextLength(
          minTextLength: 1,
          maxTextLength: 160,
        ),
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _categoryPatternMeta = const VerificationMeta(
    'categoryPattern',
  );
  @override
  late final GeneratedColumn<String> categoryPattern = GeneratedColumn<String>(
    'category_pattern',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 0,
      maxTextLength: 160,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _matchModeMeta = const VerificationMeta(
    'matchMode',
  );
  @override
  late final GeneratedColumn<String> matchMode = GeneratedColumn<String>(
    'match_mode',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('exact'),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    transactionTypePattern,
    categoryPattern,
    matchMode,
    isActive,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drop_transaction_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<DropTransactionRuleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('transaction_type_pattern')) {
      context.handle(
        _transactionTypePatternMeta,
        transactionTypePattern.isAcceptableOrUnknown(
          data['transaction_type_pattern']!,
          _transactionTypePatternMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionTypePatternMeta);
    }
    if (data.containsKey('category_pattern')) {
      context.handle(
        _categoryPatternMeta,
        categoryPattern.isAcceptableOrUnknown(
          data['category_pattern']!,
          _categoryPatternMeta,
        ),
      );
    }
    if (data.containsKey('match_mode')) {
      context.handle(
        _matchModeMeta,
        matchMode.isAcceptableOrUnknown(data['match_mode']!, _matchModeMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DropTransactionRuleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DropTransactionRuleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      transactionTypePattern: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_type_pattern'],
      )!,
      categoryPattern: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category_pattern'],
      )!,
      matchMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}match_mode'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $DropTransactionRulesTable createAlias(String alias) {
    return $DropTransactionRulesTable(attachedDatabase, alias);
  }
}

class DropTransactionRuleRow extends DataClass
    implements Insertable<DropTransactionRuleRow> {
  final int id;
  final String transactionTypePattern;
  final String categoryPattern;
  final String matchMode;
  final bool isActive;
  final String? notes;
  const DropTransactionRuleRow({
    required this.id,
    required this.transactionTypePattern,
    required this.categoryPattern,
    required this.matchMode,
    required this.isActive,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['transaction_type_pattern'] = Variable<String>(transactionTypePattern);
    map['category_pattern'] = Variable<String>(categoryPattern);
    map['match_mode'] = Variable<String>(matchMode);
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  DropTransactionRulesCompanion toCompanion(bool nullToAbsent) {
    return DropTransactionRulesCompanion(
      id: Value(id),
      transactionTypePattern: Value(transactionTypePattern),
      categoryPattern: Value(categoryPattern),
      matchMode: Value(matchMode),
      isActive: Value(isActive),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory DropTransactionRuleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DropTransactionRuleRow(
      id: serializer.fromJson<int>(json['id']),
      transactionTypePattern: serializer.fromJson<String>(
        json['transactionTypePattern'],
      ),
      categoryPattern: serializer.fromJson<String>(json['categoryPattern']),
      matchMode: serializer.fromJson<String>(json['matchMode']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'transactionTypePattern': serializer.toJson<String>(
        transactionTypePattern,
      ),
      'categoryPattern': serializer.toJson<String>(categoryPattern),
      'matchMode': serializer.toJson<String>(matchMode),
      'isActive': serializer.toJson<bool>(isActive),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  DropTransactionRuleRow copyWith({
    int? id,
    String? transactionTypePattern,
    String? categoryPattern,
    String? matchMode,
    bool? isActive,
    Value<String?> notes = const Value.absent(),
  }) => DropTransactionRuleRow(
    id: id ?? this.id,
    transactionTypePattern:
        transactionTypePattern ?? this.transactionTypePattern,
    categoryPattern: categoryPattern ?? this.categoryPattern,
    matchMode: matchMode ?? this.matchMode,
    isActive: isActive ?? this.isActive,
    notes: notes.present ? notes.value : this.notes,
  );
  DropTransactionRuleRow copyWithCompanion(DropTransactionRulesCompanion data) {
    return DropTransactionRuleRow(
      id: data.id.present ? data.id.value : this.id,
      transactionTypePattern: data.transactionTypePattern.present
          ? data.transactionTypePattern.value
          : this.transactionTypePattern,
      categoryPattern: data.categoryPattern.present
          ? data.categoryPattern.value
          : this.categoryPattern,
      matchMode: data.matchMode.present ? data.matchMode.value : this.matchMode,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DropTransactionRuleRow(')
          ..write('id: $id, ')
          ..write('transactionTypePattern: $transactionTypePattern, ')
          ..write('categoryPattern: $categoryPattern, ')
          ..write('matchMode: $matchMode, ')
          ..write('isActive: $isActive, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    transactionTypePattern,
    categoryPattern,
    matchMode,
    isActive,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DropTransactionRuleRow &&
          other.id == this.id &&
          other.transactionTypePattern == this.transactionTypePattern &&
          other.categoryPattern == this.categoryPattern &&
          other.matchMode == this.matchMode &&
          other.isActive == this.isActive &&
          other.notes == this.notes);
}

class DropTransactionRulesCompanion
    extends UpdateCompanion<DropTransactionRuleRow> {
  final Value<int> id;
  final Value<String> transactionTypePattern;
  final Value<String> categoryPattern;
  final Value<String> matchMode;
  final Value<bool> isActive;
  final Value<String?> notes;
  const DropTransactionRulesCompanion({
    this.id = const Value.absent(),
    this.transactionTypePattern = const Value.absent(),
    this.categoryPattern = const Value.absent(),
    this.matchMode = const Value.absent(),
    this.isActive = const Value.absent(),
    this.notes = const Value.absent(),
  });
  DropTransactionRulesCompanion.insert({
    this.id = const Value.absent(),
    required String transactionTypePattern,
    this.categoryPattern = const Value.absent(),
    this.matchMode = const Value.absent(),
    this.isActive = const Value.absent(),
    this.notes = const Value.absent(),
  }) : transactionTypePattern = Value(transactionTypePattern);
  static Insertable<DropTransactionRuleRow> custom({
    Expression<int>? id,
    Expression<String>? transactionTypePattern,
    Expression<String>? categoryPattern,
    Expression<String>? matchMode,
    Expression<bool>? isActive,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (transactionTypePattern != null)
        'transaction_type_pattern': transactionTypePattern,
      if (categoryPattern != null) 'category_pattern': categoryPattern,
      if (matchMode != null) 'match_mode': matchMode,
      if (isActive != null) 'is_active': isActive,
      if (notes != null) 'notes': notes,
    });
  }

  DropTransactionRulesCompanion copyWith({
    Value<int>? id,
    Value<String>? transactionTypePattern,
    Value<String>? categoryPattern,
    Value<String>? matchMode,
    Value<bool>? isActive,
    Value<String?>? notes,
  }) {
    return DropTransactionRulesCompanion(
      id: id ?? this.id,
      transactionTypePattern:
          transactionTypePattern ?? this.transactionTypePattern,
      categoryPattern: categoryPattern ?? this.categoryPattern,
      matchMode: matchMode ?? this.matchMode,
      isActive: isActive ?? this.isActive,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (transactionTypePattern.present) {
      map['transaction_type_pattern'] = Variable<String>(
        transactionTypePattern.value,
      );
    }
    if (categoryPattern.present) {
      map['category_pattern'] = Variable<String>(categoryPattern.value);
    }
    if (matchMode.present) {
      map['match_mode'] = Variable<String>(matchMode.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DropTransactionRulesCompanion(')
          ..write('id: $id, ')
          ..write('transactionTypePattern: $transactionTypePattern, ')
          ..write('categoryPattern: $categoryPattern, ')
          ..write('matchMode: $matchMode, ')
          ..write('isActive: $isActive, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $TransactionMappingRulesTable extends TransactionMappingRules
    with TableInfo<$TransactionMappingRulesTable, TransactionMappingRuleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionMappingRulesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _legacyMapIdMeta = const VerificationMeta(
    'legacyMapId',
  );
  @override
  late final GeneratedColumn<int> legacyMapId = GeneratedColumn<int>(
    'legacy_map_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(100),
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _accountNumberPatternMeta =
      const VerificationMeta('accountNumberPattern');
  @override
  late final GeneratedColumn<String> accountNumberPattern =
      GeneratedColumn<String>(
        'account_number_pattern',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _transactionDetailsPatternMeta =
      const VerificationMeta('transactionDetailsPattern');
  @override
  late final GeneratedColumn<String> transactionDetailsPattern =
      GeneratedColumn<String>(
        'transaction_details_pattern',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _merchantNamePatternMeta =
      const VerificationMeta('merchantNamePattern');
  @override
  late final GeneratedColumn<String> merchantNamePattern =
      GeneratedColumn<String>(
        'merchant_name_pattern',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _manualReviewFlagMeta = const VerificationMeta(
    'manualReviewFlag',
  );
  @override
  late final GeneratedColumn<bool> manualReviewFlag = GeneratedColumn<bool>(
    'manual_review_flag',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("manual_review_flag" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<int> supplierId = GeneratedColumn<int>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _providerIdMeta = const VerificationMeta(
    'providerId',
  );
  @override
  late final GeneratedColumn<int> providerId = GeneratedColumn<int>(
    'provider_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES providers (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _serviceIdMeta = const VerificationMeta(
    'serviceId',
  );
  @override
  late final GeneratedColumn<int> serviceId = GeneratedColumn<int>(
    'service_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES services (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _defaultDescriptionMeta =
      const VerificationMeta('defaultDescription');
  @override
  late final GeneratedColumn<String> defaultDescription =
      GeneratedColumn<String>(
        'default_description',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _splitFlagMeta = const VerificationMeta(
    'splitFlag',
  );
  @override
  late final GeneratedColumn<bool> splitFlag = GeneratedColumn<bool>(
    'split_flag',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("split_flag" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    legacyMapId,
    priority,
    accountId,
    accountNumberPattern,
    transactionDetailsPattern,
    merchantNamePattern,
    manualReviewFlag,
    supplierId,
    providerId,
    serviceId,
    defaultDescription,
    splitFlag,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transaction_mapping_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransactionMappingRuleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('legacy_map_id')) {
      context.handle(
        _legacyMapIdMeta,
        legacyMapId.isAcceptableOrUnknown(
          data['legacy_map_id']!,
          _legacyMapIdMeta,
        ),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('account_number_pattern')) {
      context.handle(
        _accountNumberPatternMeta,
        accountNumberPattern.isAcceptableOrUnknown(
          data['account_number_pattern']!,
          _accountNumberPatternMeta,
        ),
      );
    }
    if (data.containsKey('transaction_details_pattern')) {
      context.handle(
        _transactionDetailsPatternMeta,
        transactionDetailsPattern.isAcceptableOrUnknown(
          data['transaction_details_pattern']!,
          _transactionDetailsPatternMeta,
        ),
      );
    }
    if (data.containsKey('merchant_name_pattern')) {
      context.handle(
        _merchantNamePatternMeta,
        merchantNamePattern.isAcceptableOrUnknown(
          data['merchant_name_pattern']!,
          _merchantNamePatternMeta,
        ),
      );
    }
    if (data.containsKey('manual_review_flag')) {
      context.handle(
        _manualReviewFlagMeta,
        manualReviewFlag.isAcceptableOrUnknown(
          data['manual_review_flag']!,
          _manualReviewFlagMeta,
        ),
      );
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('provider_id')) {
      context.handle(
        _providerIdMeta,
        providerId.isAcceptableOrUnknown(data['provider_id']!, _providerIdMeta),
      );
    }
    if (data.containsKey('service_id')) {
      context.handle(
        _serviceIdMeta,
        serviceId.isAcceptableOrUnknown(data['service_id']!, _serviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_serviceIdMeta);
    }
    if (data.containsKey('default_description')) {
      context.handle(
        _defaultDescriptionMeta,
        defaultDescription.isAcceptableOrUnknown(
          data['default_description']!,
          _defaultDescriptionMeta,
        ),
      );
    }
    if (data.containsKey('split_flag')) {
      context.handle(
        _splitFlagMeta,
        splitFlag.isAcceptableOrUnknown(data['split_flag']!, _splitFlagMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransactionMappingRuleRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransactionMappingRuleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      legacyMapId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}legacy_map_id'],
      ),
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      ),
      accountNumberPattern: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_number_pattern'],
      ),
      transactionDetailsPattern: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_details_pattern'],
      ),
      merchantNamePattern: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}merchant_name_pattern'],
      ),
      manualReviewFlag: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}manual_review_flag'],
      )!,
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}supplier_id'],
      )!,
      providerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}provider_id'],
      ),
      serviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}service_id'],
      )!,
      defaultDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_description'],
      ),
      splitFlag: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}split_flag'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $TransactionMappingRulesTable createAlias(String alias) {
    return $TransactionMappingRulesTable(attachedDatabase, alias);
  }
}

class TransactionMappingRuleRow extends DataClass
    implements Insertable<TransactionMappingRuleRow> {
  final int id;
  final int? legacyMapId;
  final int priority;
  final int? accountId;
  final String? accountNumberPattern;
  final String? transactionDetailsPattern;
  final String? merchantNamePattern;
  final bool manualReviewFlag;
  final int supplierId;
  final int? providerId;
  final int serviceId;
  final String? defaultDescription;
  final bool splitFlag;
  final bool isActive;
  const TransactionMappingRuleRow({
    required this.id,
    this.legacyMapId,
    required this.priority,
    this.accountId,
    this.accountNumberPattern,
    this.transactionDetailsPattern,
    this.merchantNamePattern,
    required this.manualReviewFlag,
    required this.supplierId,
    this.providerId,
    required this.serviceId,
    this.defaultDescription,
    required this.splitFlag,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || legacyMapId != null) {
      map['legacy_map_id'] = Variable<int>(legacyMapId);
    }
    map['priority'] = Variable<int>(priority);
    if (!nullToAbsent || accountId != null) {
      map['account_id'] = Variable<int>(accountId);
    }
    if (!nullToAbsent || accountNumberPattern != null) {
      map['account_number_pattern'] = Variable<String>(accountNumberPattern);
    }
    if (!nullToAbsent || transactionDetailsPattern != null) {
      map['transaction_details_pattern'] = Variable<String>(
        transactionDetailsPattern,
      );
    }
    if (!nullToAbsent || merchantNamePattern != null) {
      map['merchant_name_pattern'] = Variable<String>(merchantNamePattern);
    }
    map['manual_review_flag'] = Variable<bool>(manualReviewFlag);
    map['supplier_id'] = Variable<int>(supplierId);
    if (!nullToAbsent || providerId != null) {
      map['provider_id'] = Variable<int>(providerId);
    }
    map['service_id'] = Variable<int>(serviceId);
    if (!nullToAbsent || defaultDescription != null) {
      map['default_description'] = Variable<String>(defaultDescription);
    }
    map['split_flag'] = Variable<bool>(splitFlag);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  TransactionMappingRulesCompanion toCompanion(bool nullToAbsent) {
    return TransactionMappingRulesCompanion(
      id: Value(id),
      legacyMapId: legacyMapId == null && nullToAbsent
          ? const Value.absent()
          : Value(legacyMapId),
      priority: Value(priority),
      accountId: accountId == null && nullToAbsent
          ? const Value.absent()
          : Value(accountId),
      accountNumberPattern: accountNumberPattern == null && nullToAbsent
          ? const Value.absent()
          : Value(accountNumberPattern),
      transactionDetailsPattern:
          transactionDetailsPattern == null && nullToAbsent
          ? const Value.absent()
          : Value(transactionDetailsPattern),
      merchantNamePattern: merchantNamePattern == null && nullToAbsent
          ? const Value.absent()
          : Value(merchantNamePattern),
      manualReviewFlag: Value(manualReviewFlag),
      supplierId: Value(supplierId),
      providerId: providerId == null && nullToAbsent
          ? const Value.absent()
          : Value(providerId),
      serviceId: Value(serviceId),
      defaultDescription: defaultDescription == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultDescription),
      splitFlag: Value(splitFlag),
      isActive: Value(isActive),
    );
  }

  factory TransactionMappingRuleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransactionMappingRuleRow(
      id: serializer.fromJson<int>(json['id']),
      legacyMapId: serializer.fromJson<int?>(json['legacyMapId']),
      priority: serializer.fromJson<int>(json['priority']),
      accountId: serializer.fromJson<int?>(json['accountId']),
      accountNumberPattern: serializer.fromJson<String?>(
        json['accountNumberPattern'],
      ),
      transactionDetailsPattern: serializer.fromJson<String?>(
        json['transactionDetailsPattern'],
      ),
      merchantNamePattern: serializer.fromJson<String?>(
        json['merchantNamePattern'],
      ),
      manualReviewFlag: serializer.fromJson<bool>(json['manualReviewFlag']),
      supplierId: serializer.fromJson<int>(json['supplierId']),
      providerId: serializer.fromJson<int?>(json['providerId']),
      serviceId: serializer.fromJson<int>(json['serviceId']),
      defaultDescription: serializer.fromJson<String?>(
        json['defaultDescription'],
      ),
      splitFlag: serializer.fromJson<bool>(json['splitFlag']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'legacyMapId': serializer.toJson<int?>(legacyMapId),
      'priority': serializer.toJson<int>(priority),
      'accountId': serializer.toJson<int?>(accountId),
      'accountNumberPattern': serializer.toJson<String?>(accountNumberPattern),
      'transactionDetailsPattern': serializer.toJson<String?>(
        transactionDetailsPattern,
      ),
      'merchantNamePattern': serializer.toJson<String?>(merchantNamePattern),
      'manualReviewFlag': serializer.toJson<bool>(manualReviewFlag),
      'supplierId': serializer.toJson<int>(supplierId),
      'providerId': serializer.toJson<int?>(providerId),
      'serviceId': serializer.toJson<int>(serviceId),
      'defaultDescription': serializer.toJson<String?>(defaultDescription),
      'splitFlag': serializer.toJson<bool>(splitFlag),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  TransactionMappingRuleRow copyWith({
    int? id,
    Value<int?> legacyMapId = const Value.absent(),
    int? priority,
    Value<int?> accountId = const Value.absent(),
    Value<String?> accountNumberPattern = const Value.absent(),
    Value<String?> transactionDetailsPattern = const Value.absent(),
    Value<String?> merchantNamePattern = const Value.absent(),
    bool? manualReviewFlag,
    int? supplierId,
    Value<int?> providerId = const Value.absent(),
    int? serviceId,
    Value<String?> defaultDescription = const Value.absent(),
    bool? splitFlag,
    bool? isActive,
  }) => TransactionMappingRuleRow(
    id: id ?? this.id,
    legacyMapId: legacyMapId.present ? legacyMapId.value : this.legacyMapId,
    priority: priority ?? this.priority,
    accountId: accountId.present ? accountId.value : this.accountId,
    accountNumberPattern: accountNumberPattern.present
        ? accountNumberPattern.value
        : this.accountNumberPattern,
    transactionDetailsPattern: transactionDetailsPattern.present
        ? transactionDetailsPattern.value
        : this.transactionDetailsPattern,
    merchantNamePattern: merchantNamePattern.present
        ? merchantNamePattern.value
        : this.merchantNamePattern,
    manualReviewFlag: manualReviewFlag ?? this.manualReviewFlag,
    supplierId: supplierId ?? this.supplierId,
    providerId: providerId.present ? providerId.value : this.providerId,
    serviceId: serviceId ?? this.serviceId,
    defaultDescription: defaultDescription.present
        ? defaultDescription.value
        : this.defaultDescription,
    splitFlag: splitFlag ?? this.splitFlag,
    isActive: isActive ?? this.isActive,
  );
  TransactionMappingRuleRow copyWithCompanion(
    TransactionMappingRulesCompanion data,
  ) {
    return TransactionMappingRuleRow(
      id: data.id.present ? data.id.value : this.id,
      legacyMapId: data.legacyMapId.present
          ? data.legacyMapId.value
          : this.legacyMapId,
      priority: data.priority.present ? data.priority.value : this.priority,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      accountNumberPattern: data.accountNumberPattern.present
          ? data.accountNumberPattern.value
          : this.accountNumberPattern,
      transactionDetailsPattern: data.transactionDetailsPattern.present
          ? data.transactionDetailsPattern.value
          : this.transactionDetailsPattern,
      merchantNamePattern: data.merchantNamePattern.present
          ? data.merchantNamePattern.value
          : this.merchantNamePattern,
      manualReviewFlag: data.manualReviewFlag.present
          ? data.manualReviewFlag.value
          : this.manualReviewFlag,
      supplierId: data.supplierId.present
          ? data.supplierId.value
          : this.supplierId,
      providerId: data.providerId.present
          ? data.providerId.value
          : this.providerId,
      serviceId: data.serviceId.present ? data.serviceId.value : this.serviceId,
      defaultDescription: data.defaultDescription.present
          ? data.defaultDescription.value
          : this.defaultDescription,
      splitFlag: data.splitFlag.present ? data.splitFlag.value : this.splitFlag,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransactionMappingRuleRow(')
          ..write('id: $id, ')
          ..write('legacyMapId: $legacyMapId, ')
          ..write('priority: $priority, ')
          ..write('accountId: $accountId, ')
          ..write('accountNumberPattern: $accountNumberPattern, ')
          ..write('transactionDetailsPattern: $transactionDetailsPattern, ')
          ..write('merchantNamePattern: $merchantNamePattern, ')
          ..write('manualReviewFlag: $manualReviewFlag, ')
          ..write('supplierId: $supplierId, ')
          ..write('providerId: $providerId, ')
          ..write('serviceId: $serviceId, ')
          ..write('defaultDescription: $defaultDescription, ')
          ..write('splitFlag: $splitFlag, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    legacyMapId,
    priority,
    accountId,
    accountNumberPattern,
    transactionDetailsPattern,
    merchantNamePattern,
    manualReviewFlag,
    supplierId,
    providerId,
    serviceId,
    defaultDescription,
    splitFlag,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransactionMappingRuleRow &&
          other.id == this.id &&
          other.legacyMapId == this.legacyMapId &&
          other.priority == this.priority &&
          other.accountId == this.accountId &&
          other.accountNumberPattern == this.accountNumberPattern &&
          other.transactionDetailsPattern == this.transactionDetailsPattern &&
          other.merchantNamePattern == this.merchantNamePattern &&
          other.manualReviewFlag == this.manualReviewFlag &&
          other.supplierId == this.supplierId &&
          other.providerId == this.providerId &&
          other.serviceId == this.serviceId &&
          other.defaultDescription == this.defaultDescription &&
          other.splitFlag == this.splitFlag &&
          other.isActive == this.isActive);
}

class TransactionMappingRulesCompanion
    extends UpdateCompanion<TransactionMappingRuleRow> {
  final Value<int> id;
  final Value<int?> legacyMapId;
  final Value<int> priority;
  final Value<int?> accountId;
  final Value<String?> accountNumberPattern;
  final Value<String?> transactionDetailsPattern;
  final Value<String?> merchantNamePattern;
  final Value<bool> manualReviewFlag;
  final Value<int> supplierId;
  final Value<int?> providerId;
  final Value<int> serviceId;
  final Value<String?> defaultDescription;
  final Value<bool> splitFlag;
  final Value<bool> isActive;
  const TransactionMappingRulesCompanion({
    this.id = const Value.absent(),
    this.legacyMapId = const Value.absent(),
    this.priority = const Value.absent(),
    this.accountId = const Value.absent(),
    this.accountNumberPattern = const Value.absent(),
    this.transactionDetailsPattern = const Value.absent(),
    this.merchantNamePattern = const Value.absent(),
    this.manualReviewFlag = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.providerId = const Value.absent(),
    this.serviceId = const Value.absent(),
    this.defaultDescription = const Value.absent(),
    this.splitFlag = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  TransactionMappingRulesCompanion.insert({
    this.id = const Value.absent(),
    this.legacyMapId = const Value.absent(),
    this.priority = const Value.absent(),
    this.accountId = const Value.absent(),
    this.accountNumberPattern = const Value.absent(),
    this.transactionDetailsPattern = const Value.absent(),
    this.merchantNamePattern = const Value.absent(),
    this.manualReviewFlag = const Value.absent(),
    required int supplierId,
    this.providerId = const Value.absent(),
    required int serviceId,
    this.defaultDescription = const Value.absent(),
    this.splitFlag = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : supplierId = Value(supplierId),
       serviceId = Value(serviceId);
  static Insertable<TransactionMappingRuleRow> custom({
    Expression<int>? id,
    Expression<int>? legacyMapId,
    Expression<int>? priority,
    Expression<int>? accountId,
    Expression<String>? accountNumberPattern,
    Expression<String>? transactionDetailsPattern,
    Expression<String>? merchantNamePattern,
    Expression<bool>? manualReviewFlag,
    Expression<int>? supplierId,
    Expression<int>? providerId,
    Expression<int>? serviceId,
    Expression<String>? defaultDescription,
    Expression<bool>? splitFlag,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (legacyMapId != null) 'legacy_map_id': legacyMapId,
      if (priority != null) 'priority': priority,
      if (accountId != null) 'account_id': accountId,
      if (accountNumberPattern != null)
        'account_number_pattern': accountNumberPattern,
      if (transactionDetailsPattern != null)
        'transaction_details_pattern': transactionDetailsPattern,
      if (merchantNamePattern != null)
        'merchant_name_pattern': merchantNamePattern,
      if (manualReviewFlag != null) 'manual_review_flag': manualReviewFlag,
      if (supplierId != null) 'supplier_id': supplierId,
      if (providerId != null) 'provider_id': providerId,
      if (serviceId != null) 'service_id': serviceId,
      if (defaultDescription != null) 'default_description': defaultDescription,
      if (splitFlag != null) 'split_flag': splitFlag,
      if (isActive != null) 'is_active': isActive,
    });
  }

  TransactionMappingRulesCompanion copyWith({
    Value<int>? id,
    Value<int?>? legacyMapId,
    Value<int>? priority,
    Value<int?>? accountId,
    Value<String?>? accountNumberPattern,
    Value<String?>? transactionDetailsPattern,
    Value<String?>? merchantNamePattern,
    Value<bool>? manualReviewFlag,
    Value<int>? supplierId,
    Value<int?>? providerId,
    Value<int>? serviceId,
    Value<String?>? defaultDescription,
    Value<bool>? splitFlag,
    Value<bool>? isActive,
  }) {
    return TransactionMappingRulesCompanion(
      id: id ?? this.id,
      legacyMapId: legacyMapId ?? this.legacyMapId,
      priority: priority ?? this.priority,
      accountId: accountId ?? this.accountId,
      accountNumberPattern: accountNumberPattern ?? this.accountNumberPattern,
      transactionDetailsPattern:
          transactionDetailsPattern ?? this.transactionDetailsPattern,
      merchantNamePattern: merchantNamePattern ?? this.merchantNamePattern,
      manualReviewFlag: manualReviewFlag ?? this.manualReviewFlag,
      supplierId: supplierId ?? this.supplierId,
      providerId: providerId ?? this.providerId,
      serviceId: serviceId ?? this.serviceId,
      defaultDescription: defaultDescription ?? this.defaultDescription,
      splitFlag: splitFlag ?? this.splitFlag,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (legacyMapId.present) {
      map['legacy_map_id'] = Variable<int>(legacyMapId.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (accountNumberPattern.present) {
      map['account_number_pattern'] = Variable<String>(
        accountNumberPattern.value,
      );
    }
    if (transactionDetailsPattern.present) {
      map['transaction_details_pattern'] = Variable<String>(
        transactionDetailsPattern.value,
      );
    }
    if (merchantNamePattern.present) {
      map['merchant_name_pattern'] = Variable<String>(
        merchantNamePattern.value,
      );
    }
    if (manualReviewFlag.present) {
      map['manual_review_flag'] = Variable<bool>(manualReviewFlag.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<int>(supplierId.value);
    }
    if (providerId.present) {
      map['provider_id'] = Variable<int>(providerId.value);
    }
    if (serviceId.present) {
      map['service_id'] = Variable<int>(serviceId.value);
    }
    if (defaultDescription.present) {
      map['default_description'] = Variable<String>(defaultDescription.value);
    }
    if (splitFlag.present) {
      map['split_flag'] = Variable<bool>(splitFlag.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionMappingRulesCompanion(')
          ..write('id: $id, ')
          ..write('legacyMapId: $legacyMapId, ')
          ..write('priority: $priority, ')
          ..write('accountId: $accountId, ')
          ..write('accountNumberPattern: $accountNumberPattern, ')
          ..write('transactionDetailsPattern: $transactionDetailsPattern, ')
          ..write('merchantNamePattern: $merchantNamePattern, ')
          ..write('manualReviewFlag: $manualReviewFlag, ')
          ..write('supplierId: $supplierId, ')
          ..write('providerId: $providerId, ')
          ..write('serviceId: $serviceId, ')
          ..write('defaultDescription: $defaultDescription, ')
          ..write('splitFlag: $splitFlag, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $TransactionSplitRulesTable extends TransactionSplitRules
    with TableInfo<$TransactionSplitRulesTable, TransactionSplitRuleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionSplitRulesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _mappingRuleIdMeta = const VerificationMeta(
    'mappingRuleId',
  );
  @override
  late final GeneratedColumn<int> mappingRuleId = GeneratedColumn<int>(
    'mapping_rule_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES transaction_mapping_rules (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _matchAmountMeta = const VerificationMeta(
    'matchAmount',
  );
  @override
  late final GeneratedColumn<double> matchAmount = GeneratedColumn<double>(
    'match_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toleranceMeta = const VerificationMeta(
    'tolerance',
  );
  @override
  late final GeneratedColumn<double> tolerance = GeneratedColumn<double>(
    'tolerance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.01),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mappingRuleId,
    matchAmount,
    tolerance,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transaction_split_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransactionSplitRuleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('mapping_rule_id')) {
      context.handle(
        _mappingRuleIdMeta,
        mappingRuleId.isAcceptableOrUnknown(
          data['mapping_rule_id']!,
          _mappingRuleIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mappingRuleIdMeta);
    }
    if (data.containsKey('match_amount')) {
      context.handle(
        _matchAmountMeta,
        matchAmount.isAcceptableOrUnknown(
          data['match_amount']!,
          _matchAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_matchAmountMeta);
    }
    if (data.containsKey('tolerance')) {
      context.handle(
        _toleranceMeta,
        tolerance.isAcceptableOrUnknown(data['tolerance']!, _toleranceMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransactionSplitRuleRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransactionSplitRuleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      mappingRuleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mapping_rule_id'],
      )!,
      matchAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}match_amount'],
      )!,
      tolerance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tolerance'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $TransactionSplitRulesTable createAlias(String alias) {
    return $TransactionSplitRulesTable(attachedDatabase, alias);
  }
}

class TransactionSplitRuleRow extends DataClass
    implements Insertable<TransactionSplitRuleRow> {
  final int id;
  final int mappingRuleId;
  final double matchAmount;
  final double tolerance;
  final bool isActive;
  const TransactionSplitRuleRow({
    required this.id,
    required this.mappingRuleId,
    required this.matchAmount,
    required this.tolerance,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['mapping_rule_id'] = Variable<int>(mappingRuleId);
    map['match_amount'] = Variable<double>(matchAmount);
    map['tolerance'] = Variable<double>(tolerance);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  TransactionSplitRulesCompanion toCompanion(bool nullToAbsent) {
    return TransactionSplitRulesCompanion(
      id: Value(id),
      mappingRuleId: Value(mappingRuleId),
      matchAmount: Value(matchAmount),
      tolerance: Value(tolerance),
      isActive: Value(isActive),
    );
  }

  factory TransactionSplitRuleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransactionSplitRuleRow(
      id: serializer.fromJson<int>(json['id']),
      mappingRuleId: serializer.fromJson<int>(json['mappingRuleId']),
      matchAmount: serializer.fromJson<double>(json['matchAmount']),
      tolerance: serializer.fromJson<double>(json['tolerance']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'mappingRuleId': serializer.toJson<int>(mappingRuleId),
      'matchAmount': serializer.toJson<double>(matchAmount),
      'tolerance': serializer.toJson<double>(tolerance),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  TransactionSplitRuleRow copyWith({
    int? id,
    int? mappingRuleId,
    double? matchAmount,
    double? tolerance,
    bool? isActive,
  }) => TransactionSplitRuleRow(
    id: id ?? this.id,
    mappingRuleId: mappingRuleId ?? this.mappingRuleId,
    matchAmount: matchAmount ?? this.matchAmount,
    tolerance: tolerance ?? this.tolerance,
    isActive: isActive ?? this.isActive,
  );
  TransactionSplitRuleRow copyWithCompanion(
    TransactionSplitRulesCompanion data,
  ) {
    return TransactionSplitRuleRow(
      id: data.id.present ? data.id.value : this.id,
      mappingRuleId: data.mappingRuleId.present
          ? data.mappingRuleId.value
          : this.mappingRuleId,
      matchAmount: data.matchAmount.present
          ? data.matchAmount.value
          : this.matchAmount,
      tolerance: data.tolerance.present ? data.tolerance.value : this.tolerance,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransactionSplitRuleRow(')
          ..write('id: $id, ')
          ..write('mappingRuleId: $mappingRuleId, ')
          ..write('matchAmount: $matchAmount, ')
          ..write('tolerance: $tolerance, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, mappingRuleId, matchAmount, tolerance, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransactionSplitRuleRow &&
          other.id == this.id &&
          other.mappingRuleId == this.mappingRuleId &&
          other.matchAmount == this.matchAmount &&
          other.tolerance == this.tolerance &&
          other.isActive == this.isActive);
}

class TransactionSplitRulesCompanion
    extends UpdateCompanion<TransactionSplitRuleRow> {
  final Value<int> id;
  final Value<int> mappingRuleId;
  final Value<double> matchAmount;
  final Value<double> tolerance;
  final Value<bool> isActive;
  const TransactionSplitRulesCompanion({
    this.id = const Value.absent(),
    this.mappingRuleId = const Value.absent(),
    this.matchAmount = const Value.absent(),
    this.tolerance = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  TransactionSplitRulesCompanion.insert({
    this.id = const Value.absent(),
    required int mappingRuleId,
    required double matchAmount,
    this.tolerance = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : mappingRuleId = Value(mappingRuleId),
       matchAmount = Value(matchAmount);
  static Insertable<TransactionSplitRuleRow> custom({
    Expression<int>? id,
    Expression<int>? mappingRuleId,
    Expression<double>? matchAmount,
    Expression<double>? tolerance,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mappingRuleId != null) 'mapping_rule_id': mappingRuleId,
      if (matchAmount != null) 'match_amount': matchAmount,
      if (tolerance != null) 'tolerance': tolerance,
      if (isActive != null) 'is_active': isActive,
    });
  }

  TransactionSplitRulesCompanion copyWith({
    Value<int>? id,
    Value<int>? mappingRuleId,
    Value<double>? matchAmount,
    Value<double>? tolerance,
    Value<bool>? isActive,
  }) {
    return TransactionSplitRulesCompanion(
      id: id ?? this.id,
      mappingRuleId: mappingRuleId ?? this.mappingRuleId,
      matchAmount: matchAmount ?? this.matchAmount,
      tolerance: tolerance ?? this.tolerance,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (mappingRuleId.present) {
      map['mapping_rule_id'] = Variable<int>(mappingRuleId.value);
    }
    if (matchAmount.present) {
      map['match_amount'] = Variable<double>(matchAmount.value);
    }
    if (tolerance.present) {
      map['tolerance'] = Variable<double>(tolerance.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionSplitRulesCompanion(')
          ..write('id: $id, ')
          ..write('mappingRuleId: $mappingRuleId, ')
          ..write('matchAmount: $matchAmount, ')
          ..write('tolerance: $tolerance, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $TransactionSplitLinesTable extends TransactionSplitLines
    with TableInfo<$TransactionSplitLinesTable, TransactionSplitLineRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionSplitLinesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _splitRuleIdMeta = const VerificationMeta(
    'splitRuleId',
  );
  @override
  late final GeneratedColumn<int> splitRuleId = GeneratedColumn<int>(
    'split_rule_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES transaction_split_rules (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _lineOrderMeta = const VerificationMeta(
    'lineOrder',
  );
  @override
  late final GeneratedColumn<int> lineOrder = GeneratedColumn<int>(
    'line_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _serviceIdMeta = const VerificationMeta(
    'serviceId',
  );
  @override
  late final GeneratedColumn<int> serviceId = GeneratedColumn<int>(
    'service_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES services (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _supplierIdOverrideMeta =
      const VerificationMeta('supplierIdOverride');
  @override
  late final GeneratedColumn<int> supplierIdOverride = GeneratedColumn<int>(
    'supplier_id_override',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _descriptionOverrideMeta =
      const VerificationMeta('descriptionOverride');
  @override
  late final GeneratedColumn<String> descriptionOverride =
      GeneratedColumn<String>(
        'description_override',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _manualReviewOverrideMeta =
      const VerificationMeta('manualReviewOverride');
  @override
  late final GeneratedColumn<bool> manualReviewOverride = GeneratedColumn<bool>(
    'manual_review_override',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("manual_review_override" IN (0, 1))',
    ),
  );
  static const VerificationMeta _splitAmountMeta = const VerificationMeta(
    'splitAmount',
  );
  @override
  late final GeneratedColumn<double> splitAmount = GeneratedColumn<double>(
    'split_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    splitRuleId,
    lineOrder,
    serviceId,
    supplierIdOverride,
    descriptionOverride,
    manualReviewOverride,
    splitAmount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transaction_split_lines';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransactionSplitLineRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('split_rule_id')) {
      context.handle(
        _splitRuleIdMeta,
        splitRuleId.isAcceptableOrUnknown(
          data['split_rule_id']!,
          _splitRuleIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_splitRuleIdMeta);
    }
    if (data.containsKey('line_order')) {
      context.handle(
        _lineOrderMeta,
        lineOrder.isAcceptableOrUnknown(data['line_order']!, _lineOrderMeta),
      );
    }
    if (data.containsKey('service_id')) {
      context.handle(
        _serviceIdMeta,
        serviceId.isAcceptableOrUnknown(data['service_id']!, _serviceIdMeta),
      );
    }
    if (data.containsKey('supplier_id_override')) {
      context.handle(
        _supplierIdOverrideMeta,
        supplierIdOverride.isAcceptableOrUnknown(
          data['supplier_id_override']!,
          _supplierIdOverrideMeta,
        ),
      );
    }
    if (data.containsKey('description_override')) {
      context.handle(
        _descriptionOverrideMeta,
        descriptionOverride.isAcceptableOrUnknown(
          data['description_override']!,
          _descriptionOverrideMeta,
        ),
      );
    }
    if (data.containsKey('manual_review_override')) {
      context.handle(
        _manualReviewOverrideMeta,
        manualReviewOverride.isAcceptableOrUnknown(
          data['manual_review_override']!,
          _manualReviewOverrideMeta,
        ),
      );
    }
    if (data.containsKey('split_amount')) {
      context.handle(
        _splitAmountMeta,
        splitAmount.isAcceptableOrUnknown(
          data['split_amount']!,
          _splitAmountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransactionSplitLineRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransactionSplitLineRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      splitRuleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}split_rule_id'],
      )!,
      lineOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}line_order'],
      )!,
      serviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}service_id'],
      ),
      supplierIdOverride: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}supplier_id_override'],
      ),
      descriptionOverride: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_override'],
      ),
      manualReviewOverride: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}manual_review_override'],
      ),
      splitAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}split_amount'],
      ),
    );
  }

  @override
  $TransactionSplitLinesTable createAlias(String alias) {
    return $TransactionSplitLinesTable(attachedDatabase, alias);
  }
}

class TransactionSplitLineRow extends DataClass
    implements Insertable<TransactionSplitLineRow> {
  final int id;
  final int splitRuleId;
  final int lineOrder;
  final int? serviceId;
  final int? supplierIdOverride;
  final String? descriptionOverride;
  final bool? manualReviewOverride;
  final double? splitAmount;
  const TransactionSplitLineRow({
    required this.id,
    required this.splitRuleId,
    required this.lineOrder,
    this.serviceId,
    this.supplierIdOverride,
    this.descriptionOverride,
    this.manualReviewOverride,
    this.splitAmount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['split_rule_id'] = Variable<int>(splitRuleId);
    map['line_order'] = Variable<int>(lineOrder);
    if (!nullToAbsent || serviceId != null) {
      map['service_id'] = Variable<int>(serviceId);
    }
    if (!nullToAbsent || supplierIdOverride != null) {
      map['supplier_id_override'] = Variable<int>(supplierIdOverride);
    }
    if (!nullToAbsent || descriptionOverride != null) {
      map['description_override'] = Variable<String>(descriptionOverride);
    }
    if (!nullToAbsent || manualReviewOverride != null) {
      map['manual_review_override'] = Variable<bool>(manualReviewOverride);
    }
    if (!nullToAbsent || splitAmount != null) {
      map['split_amount'] = Variable<double>(splitAmount);
    }
    return map;
  }

  TransactionSplitLinesCompanion toCompanion(bool nullToAbsent) {
    return TransactionSplitLinesCompanion(
      id: Value(id),
      splitRuleId: Value(splitRuleId),
      lineOrder: Value(lineOrder),
      serviceId: serviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(serviceId),
      supplierIdOverride: supplierIdOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(supplierIdOverride),
      descriptionOverride: descriptionOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionOverride),
      manualReviewOverride: manualReviewOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(manualReviewOverride),
      splitAmount: splitAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(splitAmount),
    );
  }

  factory TransactionSplitLineRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransactionSplitLineRow(
      id: serializer.fromJson<int>(json['id']),
      splitRuleId: serializer.fromJson<int>(json['splitRuleId']),
      lineOrder: serializer.fromJson<int>(json['lineOrder']),
      serviceId: serializer.fromJson<int?>(json['serviceId']),
      supplierIdOverride: serializer.fromJson<int?>(json['supplierIdOverride']),
      descriptionOverride: serializer.fromJson<String?>(
        json['descriptionOverride'],
      ),
      manualReviewOverride: serializer.fromJson<bool?>(
        json['manualReviewOverride'],
      ),
      splitAmount: serializer.fromJson<double?>(json['splitAmount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'splitRuleId': serializer.toJson<int>(splitRuleId),
      'lineOrder': serializer.toJson<int>(lineOrder),
      'serviceId': serializer.toJson<int?>(serviceId),
      'supplierIdOverride': serializer.toJson<int?>(supplierIdOverride),
      'descriptionOverride': serializer.toJson<String?>(descriptionOverride),
      'manualReviewOverride': serializer.toJson<bool?>(manualReviewOverride),
      'splitAmount': serializer.toJson<double?>(splitAmount),
    };
  }

  TransactionSplitLineRow copyWith({
    int? id,
    int? splitRuleId,
    int? lineOrder,
    Value<int?> serviceId = const Value.absent(),
    Value<int?> supplierIdOverride = const Value.absent(),
    Value<String?> descriptionOverride = const Value.absent(),
    Value<bool?> manualReviewOverride = const Value.absent(),
    Value<double?> splitAmount = const Value.absent(),
  }) => TransactionSplitLineRow(
    id: id ?? this.id,
    splitRuleId: splitRuleId ?? this.splitRuleId,
    lineOrder: lineOrder ?? this.lineOrder,
    serviceId: serviceId.present ? serviceId.value : this.serviceId,
    supplierIdOverride: supplierIdOverride.present
        ? supplierIdOverride.value
        : this.supplierIdOverride,
    descriptionOverride: descriptionOverride.present
        ? descriptionOverride.value
        : this.descriptionOverride,
    manualReviewOverride: manualReviewOverride.present
        ? manualReviewOverride.value
        : this.manualReviewOverride,
    splitAmount: splitAmount.present ? splitAmount.value : this.splitAmount,
  );
  TransactionSplitLineRow copyWithCompanion(
    TransactionSplitLinesCompanion data,
  ) {
    return TransactionSplitLineRow(
      id: data.id.present ? data.id.value : this.id,
      splitRuleId: data.splitRuleId.present
          ? data.splitRuleId.value
          : this.splitRuleId,
      lineOrder: data.lineOrder.present ? data.lineOrder.value : this.lineOrder,
      serviceId: data.serviceId.present ? data.serviceId.value : this.serviceId,
      supplierIdOverride: data.supplierIdOverride.present
          ? data.supplierIdOverride.value
          : this.supplierIdOverride,
      descriptionOverride: data.descriptionOverride.present
          ? data.descriptionOverride.value
          : this.descriptionOverride,
      manualReviewOverride: data.manualReviewOverride.present
          ? data.manualReviewOverride.value
          : this.manualReviewOverride,
      splitAmount: data.splitAmount.present
          ? data.splitAmount.value
          : this.splitAmount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransactionSplitLineRow(')
          ..write('id: $id, ')
          ..write('splitRuleId: $splitRuleId, ')
          ..write('lineOrder: $lineOrder, ')
          ..write('serviceId: $serviceId, ')
          ..write('supplierIdOverride: $supplierIdOverride, ')
          ..write('descriptionOverride: $descriptionOverride, ')
          ..write('manualReviewOverride: $manualReviewOverride, ')
          ..write('splitAmount: $splitAmount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    splitRuleId,
    lineOrder,
    serviceId,
    supplierIdOverride,
    descriptionOverride,
    manualReviewOverride,
    splitAmount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransactionSplitLineRow &&
          other.id == this.id &&
          other.splitRuleId == this.splitRuleId &&
          other.lineOrder == this.lineOrder &&
          other.serviceId == this.serviceId &&
          other.supplierIdOverride == this.supplierIdOverride &&
          other.descriptionOverride == this.descriptionOverride &&
          other.manualReviewOverride == this.manualReviewOverride &&
          other.splitAmount == this.splitAmount);
}

class TransactionSplitLinesCompanion
    extends UpdateCompanion<TransactionSplitLineRow> {
  final Value<int> id;
  final Value<int> splitRuleId;
  final Value<int> lineOrder;
  final Value<int?> serviceId;
  final Value<int?> supplierIdOverride;
  final Value<String?> descriptionOverride;
  final Value<bool?> manualReviewOverride;
  final Value<double?> splitAmount;
  const TransactionSplitLinesCompanion({
    this.id = const Value.absent(),
    this.splitRuleId = const Value.absent(),
    this.lineOrder = const Value.absent(),
    this.serviceId = const Value.absent(),
    this.supplierIdOverride = const Value.absent(),
    this.descriptionOverride = const Value.absent(),
    this.manualReviewOverride = const Value.absent(),
    this.splitAmount = const Value.absent(),
  });
  TransactionSplitLinesCompanion.insert({
    this.id = const Value.absent(),
    required int splitRuleId,
    this.lineOrder = const Value.absent(),
    this.serviceId = const Value.absent(),
    this.supplierIdOverride = const Value.absent(),
    this.descriptionOverride = const Value.absent(),
    this.manualReviewOverride = const Value.absent(),
    this.splitAmount = const Value.absent(),
  }) : splitRuleId = Value(splitRuleId);
  static Insertable<TransactionSplitLineRow> custom({
    Expression<int>? id,
    Expression<int>? splitRuleId,
    Expression<int>? lineOrder,
    Expression<int>? serviceId,
    Expression<int>? supplierIdOverride,
    Expression<String>? descriptionOverride,
    Expression<bool>? manualReviewOverride,
    Expression<double>? splitAmount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (splitRuleId != null) 'split_rule_id': splitRuleId,
      if (lineOrder != null) 'line_order': lineOrder,
      if (serviceId != null) 'service_id': serviceId,
      if (supplierIdOverride != null)
        'supplier_id_override': supplierIdOverride,
      if (descriptionOverride != null)
        'description_override': descriptionOverride,
      if (manualReviewOverride != null)
        'manual_review_override': manualReviewOverride,
      if (splitAmount != null) 'split_amount': splitAmount,
    });
  }

  TransactionSplitLinesCompanion copyWith({
    Value<int>? id,
    Value<int>? splitRuleId,
    Value<int>? lineOrder,
    Value<int?>? serviceId,
    Value<int?>? supplierIdOverride,
    Value<String?>? descriptionOverride,
    Value<bool?>? manualReviewOverride,
    Value<double?>? splitAmount,
  }) {
    return TransactionSplitLinesCompanion(
      id: id ?? this.id,
      splitRuleId: splitRuleId ?? this.splitRuleId,
      lineOrder: lineOrder ?? this.lineOrder,
      serviceId: serviceId ?? this.serviceId,
      supplierIdOverride: supplierIdOverride ?? this.supplierIdOverride,
      descriptionOverride: descriptionOverride ?? this.descriptionOverride,
      manualReviewOverride: manualReviewOverride ?? this.manualReviewOverride,
      splitAmount: splitAmount ?? this.splitAmount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (splitRuleId.present) {
      map['split_rule_id'] = Variable<int>(splitRuleId.value);
    }
    if (lineOrder.present) {
      map['line_order'] = Variable<int>(lineOrder.value);
    }
    if (serviceId.present) {
      map['service_id'] = Variable<int>(serviceId.value);
    }
    if (supplierIdOverride.present) {
      map['supplier_id_override'] = Variable<int>(supplierIdOverride.value);
    }
    if (descriptionOverride.present) {
      map['description_override'] = Variable<String>(descriptionOverride.value);
    }
    if (manualReviewOverride.present) {
      map['manual_review_override'] = Variable<bool>(
        manualReviewOverride.value,
      );
    }
    if (splitAmount.present) {
      map['split_amount'] = Variable<double>(splitAmount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionSplitLinesCompanion(')
          ..write('id: $id, ')
          ..write('splitRuleId: $splitRuleId, ')
          ..write('lineOrder: $lineOrder, ')
          ..write('serviceId: $serviceId, ')
          ..write('supplierIdOverride: $supplierIdOverride, ')
          ..write('descriptionOverride: $descriptionOverride, ')
          ..write('manualReviewOverride: $manualReviewOverride, ')
          ..write('splitAmount: $splitAmount')
          ..write(')'))
        .toString();
  }
}

class $StagedRawTransactionsTable extends StagedRawTransactions
    with TableInfo<$StagedRawTransactionsTable, StagedRawTransactionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StagedRawTransactionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _periodIdMeta = const VerificationMeta(
    'periodId',
  );
  @override
  late final GeneratedColumn<int> periodId = GeneratedColumn<int>(
    'period_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES processing_periods (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _rawRowIndexMeta = const VerificationMeta(
    'rawRowIndex',
  );
  @override
  late final GeneratedColumn<int> rawRowIndex = GeneratedColumn<int>(
    'raw_row_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionDateMeta = const VerificationMeta(
    'transactionDate',
  );
  @override
  late final GeneratedColumn<DateTime> transactionDate =
      GeneratedColumn<DateTime>(
        'transaction_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountNumberMeta = const VerificationMeta(
    'accountNumber',
  );
  @override
  late final GeneratedColumn<String> accountNumber = GeneratedColumn<String>(
    'account_number',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionTypeMeta = const VerificationMeta(
    'transactionType',
  );
  @override
  late final GeneratedColumn<String> transactionType = GeneratedColumn<String>(
    'transaction_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionDetailsMeta =
      const VerificationMeta('transactionDetails');
  @override
  late final GeneratedColumn<String> transactionDetails =
      GeneratedColumn<String>(
        'transaction_details',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _balanceMeta = const VerificationMeta(
    'balance',
  );
  @override
  late final GeneratedColumn<double> balance = GeneratedColumn<double>(
    'balance',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _merchantNameMeta = const VerificationMeta(
    'merchantName',
  );
  @override
  late final GeneratedColumn<String> merchantName = GeneratedColumn<String>(
    'merchant_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _processedOnMeta = const VerificationMeta(
    'processedOn',
  );
  @override
  late final GeneratedColumn<DateTime> processedOn = GeneratedColumn<DateTime>(
    'processed_on',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    periodId,
    rawRowIndex,
    transactionDate,
    amount,
    accountNumber,
    transactionType,
    transactionDetails,
    balance,
    category,
    merchantName,
    processedOn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'staged_raw_transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<StagedRawTransactionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('period_id')) {
      context.handle(
        _periodIdMeta,
        periodId.isAcceptableOrUnknown(data['period_id']!, _periodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_periodIdMeta);
    }
    if (data.containsKey('raw_row_index')) {
      context.handle(
        _rawRowIndexMeta,
        rawRowIndex.isAcceptableOrUnknown(
          data['raw_row_index']!,
          _rawRowIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rawRowIndexMeta);
    }
    if (data.containsKey('transaction_date')) {
      context.handle(
        _transactionDateMeta,
        transactionDate.isAcceptableOrUnknown(
          data['transaction_date']!,
          _transactionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionDateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('account_number')) {
      context.handle(
        _accountNumberMeta,
        accountNumber.isAcceptableOrUnknown(
          data['account_number']!,
          _accountNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountNumberMeta);
    }
    if (data.containsKey('transaction_type')) {
      context.handle(
        _transactionTypeMeta,
        transactionType.isAcceptableOrUnknown(
          data['transaction_type']!,
          _transactionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionTypeMeta);
    }
    if (data.containsKey('transaction_details')) {
      context.handle(
        _transactionDetailsMeta,
        transactionDetails.isAcceptableOrUnknown(
          data['transaction_details']!,
          _transactionDetailsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionDetailsMeta);
    }
    if (data.containsKey('balance')) {
      context.handle(
        _balanceMeta,
        balance.isAcceptableOrUnknown(data['balance']!, _balanceMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('merchant_name')) {
      context.handle(
        _merchantNameMeta,
        merchantName.isAcceptableOrUnknown(
          data['merchant_name']!,
          _merchantNameMeta,
        ),
      );
    }
    if (data.containsKey('processed_on')) {
      context.handle(
        _processedOnMeta,
        processedOn.isAcceptableOrUnknown(
          data['processed_on']!,
          _processedOnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StagedRawTransactionRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StagedRawTransactionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      periodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}period_id'],
      )!,
      rawRowIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}raw_row_index'],
      )!,
      transactionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}transaction_date'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      accountNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_number'],
      )!,
      transactionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_type'],
      )!,
      transactionDetails: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_details'],
      )!,
      balance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      merchantName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}merchant_name'],
      ),
      processedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}processed_on'],
      ),
    );
  }

  @override
  $StagedRawTransactionsTable createAlias(String alias) {
    return $StagedRawTransactionsTable(attachedDatabase, alias);
  }
}

class StagedRawTransactionRow extends DataClass
    implements Insertable<StagedRawTransactionRow> {
  final int id;
  final int periodId;
  final int rawRowIndex;
  final DateTime transactionDate;
  final double amount;
  final String accountNumber;
  final String transactionType;
  final String transactionDetails;
  final double? balance;
  final String? category;
  final String? merchantName;
  final DateTime? processedOn;
  const StagedRawTransactionRow({
    required this.id,
    required this.periodId,
    required this.rawRowIndex,
    required this.transactionDate,
    required this.amount,
    required this.accountNumber,
    required this.transactionType,
    required this.transactionDetails,
    this.balance,
    this.category,
    this.merchantName,
    this.processedOn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['period_id'] = Variable<int>(periodId);
    map['raw_row_index'] = Variable<int>(rawRowIndex);
    map['transaction_date'] = Variable<DateTime>(transactionDate);
    map['amount'] = Variable<double>(amount);
    map['account_number'] = Variable<String>(accountNumber);
    map['transaction_type'] = Variable<String>(transactionType);
    map['transaction_details'] = Variable<String>(transactionDetails);
    if (!nullToAbsent || balance != null) {
      map['balance'] = Variable<double>(balance);
    }
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    if (!nullToAbsent || merchantName != null) {
      map['merchant_name'] = Variable<String>(merchantName);
    }
    if (!nullToAbsent || processedOn != null) {
      map['processed_on'] = Variable<DateTime>(processedOn);
    }
    return map;
  }

  StagedRawTransactionsCompanion toCompanion(bool nullToAbsent) {
    return StagedRawTransactionsCompanion(
      id: Value(id),
      periodId: Value(periodId),
      rawRowIndex: Value(rawRowIndex),
      transactionDate: Value(transactionDate),
      amount: Value(amount),
      accountNumber: Value(accountNumber),
      transactionType: Value(transactionType),
      transactionDetails: Value(transactionDetails),
      balance: balance == null && nullToAbsent
          ? const Value.absent()
          : Value(balance),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      merchantName: merchantName == null && nullToAbsent
          ? const Value.absent()
          : Value(merchantName),
      processedOn: processedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(processedOn),
    );
  }

  factory StagedRawTransactionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StagedRawTransactionRow(
      id: serializer.fromJson<int>(json['id']),
      periodId: serializer.fromJson<int>(json['periodId']),
      rawRowIndex: serializer.fromJson<int>(json['rawRowIndex']),
      transactionDate: serializer.fromJson<DateTime>(json['transactionDate']),
      amount: serializer.fromJson<double>(json['amount']),
      accountNumber: serializer.fromJson<String>(json['accountNumber']),
      transactionType: serializer.fromJson<String>(json['transactionType']),
      transactionDetails: serializer.fromJson<String>(
        json['transactionDetails'],
      ),
      balance: serializer.fromJson<double?>(json['balance']),
      category: serializer.fromJson<String?>(json['category']),
      merchantName: serializer.fromJson<String?>(json['merchantName']),
      processedOn: serializer.fromJson<DateTime?>(json['processedOn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'periodId': serializer.toJson<int>(periodId),
      'rawRowIndex': serializer.toJson<int>(rawRowIndex),
      'transactionDate': serializer.toJson<DateTime>(transactionDate),
      'amount': serializer.toJson<double>(amount),
      'accountNumber': serializer.toJson<String>(accountNumber),
      'transactionType': serializer.toJson<String>(transactionType),
      'transactionDetails': serializer.toJson<String>(transactionDetails),
      'balance': serializer.toJson<double?>(balance),
      'category': serializer.toJson<String?>(category),
      'merchantName': serializer.toJson<String?>(merchantName),
      'processedOn': serializer.toJson<DateTime?>(processedOn),
    };
  }

  StagedRawTransactionRow copyWith({
    int? id,
    int? periodId,
    int? rawRowIndex,
    DateTime? transactionDate,
    double? amount,
    String? accountNumber,
    String? transactionType,
    String? transactionDetails,
    Value<double?> balance = const Value.absent(),
    Value<String?> category = const Value.absent(),
    Value<String?> merchantName = const Value.absent(),
    Value<DateTime?> processedOn = const Value.absent(),
  }) => StagedRawTransactionRow(
    id: id ?? this.id,
    periodId: periodId ?? this.periodId,
    rawRowIndex: rawRowIndex ?? this.rawRowIndex,
    transactionDate: transactionDate ?? this.transactionDate,
    amount: amount ?? this.amount,
    accountNumber: accountNumber ?? this.accountNumber,
    transactionType: transactionType ?? this.transactionType,
    transactionDetails: transactionDetails ?? this.transactionDetails,
    balance: balance.present ? balance.value : this.balance,
    category: category.present ? category.value : this.category,
    merchantName: merchantName.present ? merchantName.value : this.merchantName,
    processedOn: processedOn.present ? processedOn.value : this.processedOn,
  );
  StagedRawTransactionRow copyWithCompanion(
    StagedRawTransactionsCompanion data,
  ) {
    return StagedRawTransactionRow(
      id: data.id.present ? data.id.value : this.id,
      periodId: data.periodId.present ? data.periodId.value : this.periodId,
      rawRowIndex: data.rawRowIndex.present
          ? data.rawRowIndex.value
          : this.rawRowIndex,
      transactionDate: data.transactionDate.present
          ? data.transactionDate.value
          : this.transactionDate,
      amount: data.amount.present ? data.amount.value : this.amount,
      accountNumber: data.accountNumber.present
          ? data.accountNumber.value
          : this.accountNumber,
      transactionType: data.transactionType.present
          ? data.transactionType.value
          : this.transactionType,
      transactionDetails: data.transactionDetails.present
          ? data.transactionDetails.value
          : this.transactionDetails,
      balance: data.balance.present ? data.balance.value : this.balance,
      category: data.category.present ? data.category.value : this.category,
      merchantName: data.merchantName.present
          ? data.merchantName.value
          : this.merchantName,
      processedOn: data.processedOn.present
          ? data.processedOn.value
          : this.processedOn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StagedRawTransactionRow(')
          ..write('id: $id, ')
          ..write('periodId: $periodId, ')
          ..write('rawRowIndex: $rawRowIndex, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('amount: $amount, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('transactionType: $transactionType, ')
          ..write('transactionDetails: $transactionDetails, ')
          ..write('balance: $balance, ')
          ..write('category: $category, ')
          ..write('merchantName: $merchantName, ')
          ..write('processedOn: $processedOn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    periodId,
    rawRowIndex,
    transactionDate,
    amount,
    accountNumber,
    transactionType,
    transactionDetails,
    balance,
    category,
    merchantName,
    processedOn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StagedRawTransactionRow &&
          other.id == this.id &&
          other.periodId == this.periodId &&
          other.rawRowIndex == this.rawRowIndex &&
          other.transactionDate == this.transactionDate &&
          other.amount == this.amount &&
          other.accountNumber == this.accountNumber &&
          other.transactionType == this.transactionType &&
          other.transactionDetails == this.transactionDetails &&
          other.balance == this.balance &&
          other.category == this.category &&
          other.merchantName == this.merchantName &&
          other.processedOn == this.processedOn);
}

class StagedRawTransactionsCompanion
    extends UpdateCompanion<StagedRawTransactionRow> {
  final Value<int> id;
  final Value<int> periodId;
  final Value<int> rawRowIndex;
  final Value<DateTime> transactionDate;
  final Value<double> amount;
  final Value<String> accountNumber;
  final Value<String> transactionType;
  final Value<String> transactionDetails;
  final Value<double?> balance;
  final Value<String?> category;
  final Value<String?> merchantName;
  final Value<DateTime?> processedOn;
  const StagedRawTransactionsCompanion({
    this.id = const Value.absent(),
    this.periodId = const Value.absent(),
    this.rawRowIndex = const Value.absent(),
    this.transactionDate = const Value.absent(),
    this.amount = const Value.absent(),
    this.accountNumber = const Value.absent(),
    this.transactionType = const Value.absent(),
    this.transactionDetails = const Value.absent(),
    this.balance = const Value.absent(),
    this.category = const Value.absent(),
    this.merchantName = const Value.absent(),
    this.processedOn = const Value.absent(),
  });
  StagedRawTransactionsCompanion.insert({
    this.id = const Value.absent(),
    required int periodId,
    required int rawRowIndex,
    required DateTime transactionDate,
    required double amount,
    required String accountNumber,
    required String transactionType,
    required String transactionDetails,
    this.balance = const Value.absent(),
    this.category = const Value.absent(),
    this.merchantName = const Value.absent(),
    this.processedOn = const Value.absent(),
  }) : periodId = Value(periodId),
       rawRowIndex = Value(rawRowIndex),
       transactionDate = Value(transactionDate),
       amount = Value(amount),
       accountNumber = Value(accountNumber),
       transactionType = Value(transactionType),
       transactionDetails = Value(transactionDetails);
  static Insertable<StagedRawTransactionRow> custom({
    Expression<int>? id,
    Expression<int>? periodId,
    Expression<int>? rawRowIndex,
    Expression<DateTime>? transactionDate,
    Expression<double>? amount,
    Expression<String>? accountNumber,
    Expression<String>? transactionType,
    Expression<String>? transactionDetails,
    Expression<double>? balance,
    Expression<String>? category,
    Expression<String>? merchantName,
    Expression<DateTime>? processedOn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (periodId != null) 'period_id': periodId,
      if (rawRowIndex != null) 'raw_row_index': rawRowIndex,
      if (transactionDate != null) 'transaction_date': transactionDate,
      if (amount != null) 'amount': amount,
      if (accountNumber != null) 'account_number': accountNumber,
      if (transactionType != null) 'transaction_type': transactionType,
      if (transactionDetails != null) 'transaction_details': transactionDetails,
      if (balance != null) 'balance': balance,
      if (category != null) 'category': category,
      if (merchantName != null) 'merchant_name': merchantName,
      if (processedOn != null) 'processed_on': processedOn,
    });
  }

  StagedRawTransactionsCompanion copyWith({
    Value<int>? id,
    Value<int>? periodId,
    Value<int>? rawRowIndex,
    Value<DateTime>? transactionDate,
    Value<double>? amount,
    Value<String>? accountNumber,
    Value<String>? transactionType,
    Value<String>? transactionDetails,
    Value<double?>? balance,
    Value<String?>? category,
    Value<String?>? merchantName,
    Value<DateTime?>? processedOn,
  }) {
    return StagedRawTransactionsCompanion(
      id: id ?? this.id,
      periodId: periodId ?? this.periodId,
      rawRowIndex: rawRowIndex ?? this.rawRowIndex,
      transactionDate: transactionDate ?? this.transactionDate,
      amount: amount ?? this.amount,
      accountNumber: accountNumber ?? this.accountNumber,
      transactionType: transactionType ?? this.transactionType,
      transactionDetails: transactionDetails ?? this.transactionDetails,
      balance: balance ?? this.balance,
      category: category ?? this.category,
      merchantName: merchantName ?? this.merchantName,
      processedOn: processedOn ?? this.processedOn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (periodId.present) {
      map['period_id'] = Variable<int>(periodId.value);
    }
    if (rawRowIndex.present) {
      map['raw_row_index'] = Variable<int>(rawRowIndex.value);
    }
    if (transactionDate.present) {
      map['transaction_date'] = Variable<DateTime>(transactionDate.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (accountNumber.present) {
      map['account_number'] = Variable<String>(accountNumber.value);
    }
    if (transactionType.present) {
      map['transaction_type'] = Variable<String>(transactionType.value);
    }
    if (transactionDetails.present) {
      map['transaction_details'] = Variable<String>(transactionDetails.value);
    }
    if (balance.present) {
      map['balance'] = Variable<double>(balance.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (merchantName.present) {
      map['merchant_name'] = Variable<String>(merchantName.value);
    }
    if (processedOn.present) {
      map['processed_on'] = Variable<DateTime>(processedOn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StagedRawTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('periodId: $periodId, ')
          ..write('rawRowIndex: $rawRowIndex, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('amount: $amount, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('transactionType: $transactionType, ')
          ..write('transactionDetails: $transactionDetails, ')
          ..write('balance: $balance, ')
          ..write('category: $category, ')
          ..write('merchantName: $merchantName, ')
          ..write('processedOn: $processedOn')
          ..write(')'))
        .toString();
  }
}

class $StagedTransactionsTable extends StagedTransactions
    with TableInfo<$StagedTransactionsTable, StagedTransactionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StagedTransactionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _periodIdMeta = const VerificationMeta(
    'periodId',
  );
  @override
  late final GeneratedColumn<int> periodId = GeneratedColumn<int>(
    'period_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES processing_periods (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _rawRowIndexMeta = const VerificationMeta(
    'rawRowIndex',
  );
  @override
  late final GeneratedColumn<int> rawRowIndex = GeneratedColumn<int>(
    'raw_row_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _splitLineIndexMeta = const VerificationMeta(
    'splitLineIndex',
  );
  @override
  late final GeneratedColumn<int> splitLineIndex = GeneratedColumn<int>(
    'split_line_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _datePaidMeta = const VerificationMeta(
    'datePaid',
  );
  @override
  late final GeneratedColumn<DateTime> datePaid = GeneratedColumn<DateTime>(
    'date_paid',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rawAccountNumberMeta = const VerificationMeta(
    'rawAccountNumber',
  );
  @override
  late final GeneratedColumn<String> rawAccountNumber = GeneratedColumn<String>(
    'raw_account_number',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionTypeMeta = const VerificationMeta(
    'transactionType',
  );
  @override
  late final GeneratedColumn<String> transactionType = GeneratedColumn<String>(
    'transaction_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionDetailsMeta =
      const VerificationMeta('transactionDetails');
  @override
  late final GeneratedColumn<String> transactionDetails =
      GeneratedColumn<String>(
        'transaction_details',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _merchantNameMeta = const VerificationMeta(
    'merchantName',
  );
  @override
  late final GeneratedColumn<String> merchantName = GeneratedColumn<String>(
    'merchant_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rawAmountMeta = const VerificationMeta(
    'rawAmount',
  );
  @override
  late final GeneratedColumn<double> rawAmount = GeneratedColumn<double>(
    'raw_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _balanceMeta = const VerificationMeta(
    'balance',
  );
  @override
  late final GeneratedColumn<double> balance = GeneratedColumn<double>(
    'balance',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _processedOnMeta = const VerificationMeta(
    'processedOn',
  );
  @override
  late final GeneratedColumn<DateTime> processedOn = GeneratedColumn<DateTime>(
    'processed_on',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<int> supplierId = GeneratedColumn<int>(
    'supplier_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _providerIdMeta = const VerificationMeta(
    'providerId',
  );
  @override
  late final GeneratedColumn<int> providerId = GeneratedColumn<int>(
    'provider_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES providers (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _serviceIdMeta = const VerificationMeta(
    'serviceId',
  );
  @override
  late final GeneratedColumn<int> serviceId = GeneratedColumn<int>(
    'service_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES services (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _mappingRuleIdMeta = const VerificationMeta(
    'mappingRuleId',
  );
  @override
  late final GeneratedColumn<int> mappingRuleId = GeneratedColumn<int>(
    'mapping_rule_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES transaction_mapping_rules (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceNumberMeta = const VerificationMeta(
    'referenceNumber',
  );
  @override
  late final GeneratedColumn<String> referenceNumber = GeneratedColumn<String>(
    'reference_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDroppedMeta = const VerificationMeta(
    'isDropped',
  );
  @override
  late final GeneratedColumn<bool> isDropped = GeneratedColumn<bool>(
    'is_dropped',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dropped" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isUnmappedMeta = const VerificationMeta(
    'isUnmapped',
  );
  @override
  late final GeneratedColumn<bool> isUnmapped = GeneratedColumn<bool>(
    'is_unmapped',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_unmapped" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _needsManualReviewMeta = const VerificationMeta(
    'needsManualReview',
  );
  @override
  late final GeneratedColumn<bool> needsManualReview = GeneratedColumn<bool>(
    'needs_manual_review',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("needs_manual_review" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isSplitChildMeta = const VerificationMeta(
    'isSplitChild',
  );
  @override
  late final GeneratedColumn<bool> isSplitChild = GeneratedColumn<bool>(
    'is_split_child',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_split_child" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    periodId,
    rawRowIndex,
    splitLineIndex,
    datePaid,
    rawAccountNumber,
    transactionType,
    transactionDetails,
    merchantName,
    category,
    rawAmount,
    balance,
    processedOn,
    accountId,
    supplierId,
    providerId,
    serviceId,
    mappingRuleId,
    description,
    referenceNumber,
    amount,
    isDropped,
    isUnmapped,
    needsManualReview,
    isSplitChild,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'staged_transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<StagedTransactionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('period_id')) {
      context.handle(
        _periodIdMeta,
        periodId.isAcceptableOrUnknown(data['period_id']!, _periodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_periodIdMeta);
    }
    if (data.containsKey('raw_row_index')) {
      context.handle(
        _rawRowIndexMeta,
        rawRowIndex.isAcceptableOrUnknown(
          data['raw_row_index']!,
          _rawRowIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rawRowIndexMeta);
    }
    if (data.containsKey('split_line_index')) {
      context.handle(
        _splitLineIndexMeta,
        splitLineIndex.isAcceptableOrUnknown(
          data['split_line_index']!,
          _splitLineIndexMeta,
        ),
      );
    }
    if (data.containsKey('date_paid')) {
      context.handle(
        _datePaidMeta,
        datePaid.isAcceptableOrUnknown(data['date_paid']!, _datePaidMeta),
      );
    } else if (isInserting) {
      context.missing(_datePaidMeta);
    }
    if (data.containsKey('raw_account_number')) {
      context.handle(
        _rawAccountNumberMeta,
        rawAccountNumber.isAcceptableOrUnknown(
          data['raw_account_number']!,
          _rawAccountNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rawAccountNumberMeta);
    }
    if (data.containsKey('transaction_type')) {
      context.handle(
        _transactionTypeMeta,
        transactionType.isAcceptableOrUnknown(
          data['transaction_type']!,
          _transactionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionTypeMeta);
    }
    if (data.containsKey('transaction_details')) {
      context.handle(
        _transactionDetailsMeta,
        transactionDetails.isAcceptableOrUnknown(
          data['transaction_details']!,
          _transactionDetailsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionDetailsMeta);
    }
    if (data.containsKey('merchant_name')) {
      context.handle(
        _merchantNameMeta,
        merchantName.isAcceptableOrUnknown(
          data['merchant_name']!,
          _merchantNameMeta,
        ),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('raw_amount')) {
      context.handle(
        _rawAmountMeta,
        rawAmount.isAcceptableOrUnknown(data['raw_amount']!, _rawAmountMeta),
      );
    } else if (isInserting) {
      context.missing(_rawAmountMeta);
    }
    if (data.containsKey('balance')) {
      context.handle(
        _balanceMeta,
        balance.isAcceptableOrUnknown(data['balance']!, _balanceMeta),
      );
    }
    if (data.containsKey('processed_on')) {
      context.handle(
        _processedOnMeta,
        processedOn.isAcceptableOrUnknown(
          data['processed_on']!,
          _processedOnMeta,
        ),
      );
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    }
    if (data.containsKey('provider_id')) {
      context.handle(
        _providerIdMeta,
        providerId.isAcceptableOrUnknown(data['provider_id']!, _providerIdMeta),
      );
    }
    if (data.containsKey('service_id')) {
      context.handle(
        _serviceIdMeta,
        serviceId.isAcceptableOrUnknown(data['service_id']!, _serviceIdMeta),
      );
    }
    if (data.containsKey('mapping_rule_id')) {
      context.handle(
        _mappingRuleIdMeta,
        mappingRuleId.isAcceptableOrUnknown(
          data['mapping_rule_id']!,
          _mappingRuleIdMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('reference_number')) {
      context.handle(
        _referenceNumberMeta,
        referenceNumber.isAcceptableOrUnknown(
          data['reference_number']!,
          _referenceNumberMeta,
        ),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('is_dropped')) {
      context.handle(
        _isDroppedMeta,
        isDropped.isAcceptableOrUnknown(data['is_dropped']!, _isDroppedMeta),
      );
    }
    if (data.containsKey('is_unmapped')) {
      context.handle(
        _isUnmappedMeta,
        isUnmapped.isAcceptableOrUnknown(data['is_unmapped']!, _isUnmappedMeta),
      );
    }
    if (data.containsKey('needs_manual_review')) {
      context.handle(
        _needsManualReviewMeta,
        needsManualReview.isAcceptableOrUnknown(
          data['needs_manual_review']!,
          _needsManualReviewMeta,
        ),
      );
    }
    if (data.containsKey('is_split_child')) {
      context.handle(
        _isSplitChildMeta,
        isSplitChild.isAcceptableOrUnknown(
          data['is_split_child']!,
          _isSplitChildMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StagedTransactionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StagedTransactionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      periodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}period_id'],
      )!,
      rawRowIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}raw_row_index'],
      )!,
      splitLineIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}split_line_index'],
      )!,
      datePaid: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_paid'],
      )!,
      rawAccountNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_account_number'],
      )!,
      transactionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_type'],
      )!,
      transactionDetails: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_details'],
      )!,
      merchantName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}merchant_name'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      rawAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}raw_amount'],
      )!,
      balance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance'],
      ),
      processedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}processed_on'],
      ),
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      ),
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}supplier_id'],
      ),
      providerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}provider_id'],
      ),
      serviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}service_id'],
      ),
      mappingRuleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mapping_rule_id'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      referenceNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_number'],
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      isDropped: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dropped'],
      )!,
      isUnmapped: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_unmapped'],
      )!,
      needsManualReview: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}needs_manual_review'],
      )!,
      isSplitChild: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_split_child'],
      )!,
    );
  }

  @override
  $StagedTransactionsTable createAlias(String alias) {
    return $StagedTransactionsTable(attachedDatabase, alias);
  }
}

class StagedTransactionRow extends DataClass
    implements Insertable<StagedTransactionRow> {
  final int id;
  final int periodId;
  final int rawRowIndex;
  final int splitLineIndex;
  final DateTime datePaid;
  final String rawAccountNumber;
  final String transactionType;
  final String transactionDetails;
  final String? merchantName;
  final String? category;
  final double rawAmount;
  final double? balance;
  final DateTime? processedOn;
  final int? accountId;
  final int? supplierId;
  final int? providerId;
  final int? serviceId;
  final int? mappingRuleId;
  final String? description;
  final String? referenceNumber;
  final double amount;
  final bool isDropped;
  final bool isUnmapped;
  final bool needsManualReview;
  final bool isSplitChild;
  const StagedTransactionRow({
    required this.id,
    required this.periodId,
    required this.rawRowIndex,
    required this.splitLineIndex,
    required this.datePaid,
    required this.rawAccountNumber,
    required this.transactionType,
    required this.transactionDetails,
    this.merchantName,
    this.category,
    required this.rawAmount,
    this.balance,
    this.processedOn,
    this.accountId,
    this.supplierId,
    this.providerId,
    this.serviceId,
    this.mappingRuleId,
    this.description,
    this.referenceNumber,
    required this.amount,
    required this.isDropped,
    required this.isUnmapped,
    required this.needsManualReview,
    required this.isSplitChild,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['period_id'] = Variable<int>(periodId);
    map['raw_row_index'] = Variable<int>(rawRowIndex);
    map['split_line_index'] = Variable<int>(splitLineIndex);
    map['date_paid'] = Variable<DateTime>(datePaid);
    map['raw_account_number'] = Variable<String>(rawAccountNumber);
    map['transaction_type'] = Variable<String>(transactionType);
    map['transaction_details'] = Variable<String>(transactionDetails);
    if (!nullToAbsent || merchantName != null) {
      map['merchant_name'] = Variable<String>(merchantName);
    }
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    map['raw_amount'] = Variable<double>(rawAmount);
    if (!nullToAbsent || balance != null) {
      map['balance'] = Variable<double>(balance);
    }
    if (!nullToAbsent || processedOn != null) {
      map['processed_on'] = Variable<DateTime>(processedOn);
    }
    if (!nullToAbsent || accountId != null) {
      map['account_id'] = Variable<int>(accountId);
    }
    if (!nullToAbsent || supplierId != null) {
      map['supplier_id'] = Variable<int>(supplierId);
    }
    if (!nullToAbsent || providerId != null) {
      map['provider_id'] = Variable<int>(providerId);
    }
    if (!nullToAbsent || serviceId != null) {
      map['service_id'] = Variable<int>(serviceId);
    }
    if (!nullToAbsent || mappingRuleId != null) {
      map['mapping_rule_id'] = Variable<int>(mappingRuleId);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || referenceNumber != null) {
      map['reference_number'] = Variable<String>(referenceNumber);
    }
    map['amount'] = Variable<double>(amount);
    map['is_dropped'] = Variable<bool>(isDropped);
    map['is_unmapped'] = Variable<bool>(isUnmapped);
    map['needs_manual_review'] = Variable<bool>(needsManualReview);
    map['is_split_child'] = Variable<bool>(isSplitChild);
    return map;
  }

  StagedTransactionsCompanion toCompanion(bool nullToAbsent) {
    return StagedTransactionsCompanion(
      id: Value(id),
      periodId: Value(periodId),
      rawRowIndex: Value(rawRowIndex),
      splitLineIndex: Value(splitLineIndex),
      datePaid: Value(datePaid),
      rawAccountNumber: Value(rawAccountNumber),
      transactionType: Value(transactionType),
      transactionDetails: Value(transactionDetails),
      merchantName: merchantName == null && nullToAbsent
          ? const Value.absent()
          : Value(merchantName),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      rawAmount: Value(rawAmount),
      balance: balance == null && nullToAbsent
          ? const Value.absent()
          : Value(balance),
      processedOn: processedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(processedOn),
      accountId: accountId == null && nullToAbsent
          ? const Value.absent()
          : Value(accountId),
      supplierId: supplierId == null && nullToAbsent
          ? const Value.absent()
          : Value(supplierId),
      providerId: providerId == null && nullToAbsent
          ? const Value.absent()
          : Value(providerId),
      serviceId: serviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(serviceId),
      mappingRuleId: mappingRuleId == null && nullToAbsent
          ? const Value.absent()
          : Value(mappingRuleId),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      referenceNumber: referenceNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceNumber),
      amount: Value(amount),
      isDropped: Value(isDropped),
      isUnmapped: Value(isUnmapped),
      needsManualReview: Value(needsManualReview),
      isSplitChild: Value(isSplitChild),
    );
  }

  factory StagedTransactionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StagedTransactionRow(
      id: serializer.fromJson<int>(json['id']),
      periodId: serializer.fromJson<int>(json['periodId']),
      rawRowIndex: serializer.fromJson<int>(json['rawRowIndex']),
      splitLineIndex: serializer.fromJson<int>(json['splitLineIndex']),
      datePaid: serializer.fromJson<DateTime>(json['datePaid']),
      rawAccountNumber: serializer.fromJson<String>(json['rawAccountNumber']),
      transactionType: serializer.fromJson<String>(json['transactionType']),
      transactionDetails: serializer.fromJson<String>(
        json['transactionDetails'],
      ),
      merchantName: serializer.fromJson<String?>(json['merchantName']),
      category: serializer.fromJson<String?>(json['category']),
      rawAmount: serializer.fromJson<double>(json['rawAmount']),
      balance: serializer.fromJson<double?>(json['balance']),
      processedOn: serializer.fromJson<DateTime?>(json['processedOn']),
      accountId: serializer.fromJson<int?>(json['accountId']),
      supplierId: serializer.fromJson<int?>(json['supplierId']),
      providerId: serializer.fromJson<int?>(json['providerId']),
      serviceId: serializer.fromJson<int?>(json['serviceId']),
      mappingRuleId: serializer.fromJson<int?>(json['mappingRuleId']),
      description: serializer.fromJson<String?>(json['description']),
      referenceNumber: serializer.fromJson<String?>(json['referenceNumber']),
      amount: serializer.fromJson<double>(json['amount']),
      isDropped: serializer.fromJson<bool>(json['isDropped']),
      isUnmapped: serializer.fromJson<bool>(json['isUnmapped']),
      needsManualReview: serializer.fromJson<bool>(json['needsManualReview']),
      isSplitChild: serializer.fromJson<bool>(json['isSplitChild']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'periodId': serializer.toJson<int>(periodId),
      'rawRowIndex': serializer.toJson<int>(rawRowIndex),
      'splitLineIndex': serializer.toJson<int>(splitLineIndex),
      'datePaid': serializer.toJson<DateTime>(datePaid),
      'rawAccountNumber': serializer.toJson<String>(rawAccountNumber),
      'transactionType': serializer.toJson<String>(transactionType),
      'transactionDetails': serializer.toJson<String>(transactionDetails),
      'merchantName': serializer.toJson<String?>(merchantName),
      'category': serializer.toJson<String?>(category),
      'rawAmount': serializer.toJson<double>(rawAmount),
      'balance': serializer.toJson<double?>(balance),
      'processedOn': serializer.toJson<DateTime?>(processedOn),
      'accountId': serializer.toJson<int?>(accountId),
      'supplierId': serializer.toJson<int?>(supplierId),
      'providerId': serializer.toJson<int?>(providerId),
      'serviceId': serializer.toJson<int?>(serviceId),
      'mappingRuleId': serializer.toJson<int?>(mappingRuleId),
      'description': serializer.toJson<String?>(description),
      'referenceNumber': serializer.toJson<String?>(referenceNumber),
      'amount': serializer.toJson<double>(amount),
      'isDropped': serializer.toJson<bool>(isDropped),
      'isUnmapped': serializer.toJson<bool>(isUnmapped),
      'needsManualReview': serializer.toJson<bool>(needsManualReview),
      'isSplitChild': serializer.toJson<bool>(isSplitChild),
    };
  }

  StagedTransactionRow copyWith({
    int? id,
    int? periodId,
    int? rawRowIndex,
    int? splitLineIndex,
    DateTime? datePaid,
    String? rawAccountNumber,
    String? transactionType,
    String? transactionDetails,
    Value<String?> merchantName = const Value.absent(),
    Value<String?> category = const Value.absent(),
    double? rawAmount,
    Value<double?> balance = const Value.absent(),
    Value<DateTime?> processedOn = const Value.absent(),
    Value<int?> accountId = const Value.absent(),
    Value<int?> supplierId = const Value.absent(),
    Value<int?> providerId = const Value.absent(),
    Value<int?> serviceId = const Value.absent(),
    Value<int?> mappingRuleId = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<String?> referenceNumber = const Value.absent(),
    double? amount,
    bool? isDropped,
    bool? isUnmapped,
    bool? needsManualReview,
    bool? isSplitChild,
  }) => StagedTransactionRow(
    id: id ?? this.id,
    periodId: periodId ?? this.periodId,
    rawRowIndex: rawRowIndex ?? this.rawRowIndex,
    splitLineIndex: splitLineIndex ?? this.splitLineIndex,
    datePaid: datePaid ?? this.datePaid,
    rawAccountNumber: rawAccountNumber ?? this.rawAccountNumber,
    transactionType: transactionType ?? this.transactionType,
    transactionDetails: transactionDetails ?? this.transactionDetails,
    merchantName: merchantName.present ? merchantName.value : this.merchantName,
    category: category.present ? category.value : this.category,
    rawAmount: rawAmount ?? this.rawAmount,
    balance: balance.present ? balance.value : this.balance,
    processedOn: processedOn.present ? processedOn.value : this.processedOn,
    accountId: accountId.present ? accountId.value : this.accountId,
    supplierId: supplierId.present ? supplierId.value : this.supplierId,
    providerId: providerId.present ? providerId.value : this.providerId,
    serviceId: serviceId.present ? serviceId.value : this.serviceId,
    mappingRuleId: mappingRuleId.present
        ? mappingRuleId.value
        : this.mappingRuleId,
    description: description.present ? description.value : this.description,
    referenceNumber: referenceNumber.present
        ? referenceNumber.value
        : this.referenceNumber,
    amount: amount ?? this.amount,
    isDropped: isDropped ?? this.isDropped,
    isUnmapped: isUnmapped ?? this.isUnmapped,
    needsManualReview: needsManualReview ?? this.needsManualReview,
    isSplitChild: isSplitChild ?? this.isSplitChild,
  );
  StagedTransactionRow copyWithCompanion(StagedTransactionsCompanion data) {
    return StagedTransactionRow(
      id: data.id.present ? data.id.value : this.id,
      periodId: data.periodId.present ? data.periodId.value : this.periodId,
      rawRowIndex: data.rawRowIndex.present
          ? data.rawRowIndex.value
          : this.rawRowIndex,
      splitLineIndex: data.splitLineIndex.present
          ? data.splitLineIndex.value
          : this.splitLineIndex,
      datePaid: data.datePaid.present ? data.datePaid.value : this.datePaid,
      rawAccountNumber: data.rawAccountNumber.present
          ? data.rawAccountNumber.value
          : this.rawAccountNumber,
      transactionType: data.transactionType.present
          ? data.transactionType.value
          : this.transactionType,
      transactionDetails: data.transactionDetails.present
          ? data.transactionDetails.value
          : this.transactionDetails,
      merchantName: data.merchantName.present
          ? data.merchantName.value
          : this.merchantName,
      category: data.category.present ? data.category.value : this.category,
      rawAmount: data.rawAmount.present ? data.rawAmount.value : this.rawAmount,
      balance: data.balance.present ? data.balance.value : this.balance,
      processedOn: data.processedOn.present
          ? data.processedOn.value
          : this.processedOn,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      supplierId: data.supplierId.present
          ? data.supplierId.value
          : this.supplierId,
      providerId: data.providerId.present
          ? data.providerId.value
          : this.providerId,
      serviceId: data.serviceId.present ? data.serviceId.value : this.serviceId,
      mappingRuleId: data.mappingRuleId.present
          ? data.mappingRuleId.value
          : this.mappingRuleId,
      description: data.description.present
          ? data.description.value
          : this.description,
      referenceNumber: data.referenceNumber.present
          ? data.referenceNumber.value
          : this.referenceNumber,
      amount: data.amount.present ? data.amount.value : this.amount,
      isDropped: data.isDropped.present ? data.isDropped.value : this.isDropped,
      isUnmapped: data.isUnmapped.present
          ? data.isUnmapped.value
          : this.isUnmapped,
      needsManualReview: data.needsManualReview.present
          ? data.needsManualReview.value
          : this.needsManualReview,
      isSplitChild: data.isSplitChild.present
          ? data.isSplitChild.value
          : this.isSplitChild,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StagedTransactionRow(')
          ..write('id: $id, ')
          ..write('periodId: $periodId, ')
          ..write('rawRowIndex: $rawRowIndex, ')
          ..write('splitLineIndex: $splitLineIndex, ')
          ..write('datePaid: $datePaid, ')
          ..write('rawAccountNumber: $rawAccountNumber, ')
          ..write('transactionType: $transactionType, ')
          ..write('transactionDetails: $transactionDetails, ')
          ..write('merchantName: $merchantName, ')
          ..write('category: $category, ')
          ..write('rawAmount: $rawAmount, ')
          ..write('balance: $balance, ')
          ..write('processedOn: $processedOn, ')
          ..write('accountId: $accountId, ')
          ..write('supplierId: $supplierId, ')
          ..write('providerId: $providerId, ')
          ..write('serviceId: $serviceId, ')
          ..write('mappingRuleId: $mappingRuleId, ')
          ..write('description: $description, ')
          ..write('referenceNumber: $referenceNumber, ')
          ..write('amount: $amount, ')
          ..write('isDropped: $isDropped, ')
          ..write('isUnmapped: $isUnmapped, ')
          ..write('needsManualReview: $needsManualReview, ')
          ..write('isSplitChild: $isSplitChild')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    periodId,
    rawRowIndex,
    splitLineIndex,
    datePaid,
    rawAccountNumber,
    transactionType,
    transactionDetails,
    merchantName,
    category,
    rawAmount,
    balance,
    processedOn,
    accountId,
    supplierId,
    providerId,
    serviceId,
    mappingRuleId,
    description,
    referenceNumber,
    amount,
    isDropped,
    isUnmapped,
    needsManualReview,
    isSplitChild,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StagedTransactionRow &&
          other.id == this.id &&
          other.periodId == this.periodId &&
          other.rawRowIndex == this.rawRowIndex &&
          other.splitLineIndex == this.splitLineIndex &&
          other.datePaid == this.datePaid &&
          other.rawAccountNumber == this.rawAccountNumber &&
          other.transactionType == this.transactionType &&
          other.transactionDetails == this.transactionDetails &&
          other.merchantName == this.merchantName &&
          other.category == this.category &&
          other.rawAmount == this.rawAmount &&
          other.balance == this.balance &&
          other.processedOn == this.processedOn &&
          other.accountId == this.accountId &&
          other.supplierId == this.supplierId &&
          other.providerId == this.providerId &&
          other.serviceId == this.serviceId &&
          other.mappingRuleId == this.mappingRuleId &&
          other.description == this.description &&
          other.referenceNumber == this.referenceNumber &&
          other.amount == this.amount &&
          other.isDropped == this.isDropped &&
          other.isUnmapped == this.isUnmapped &&
          other.needsManualReview == this.needsManualReview &&
          other.isSplitChild == this.isSplitChild);
}

class StagedTransactionsCompanion
    extends UpdateCompanion<StagedTransactionRow> {
  final Value<int> id;
  final Value<int> periodId;
  final Value<int> rawRowIndex;
  final Value<int> splitLineIndex;
  final Value<DateTime> datePaid;
  final Value<String> rawAccountNumber;
  final Value<String> transactionType;
  final Value<String> transactionDetails;
  final Value<String?> merchantName;
  final Value<String?> category;
  final Value<double> rawAmount;
  final Value<double?> balance;
  final Value<DateTime?> processedOn;
  final Value<int?> accountId;
  final Value<int?> supplierId;
  final Value<int?> providerId;
  final Value<int?> serviceId;
  final Value<int?> mappingRuleId;
  final Value<String?> description;
  final Value<String?> referenceNumber;
  final Value<double> amount;
  final Value<bool> isDropped;
  final Value<bool> isUnmapped;
  final Value<bool> needsManualReview;
  final Value<bool> isSplitChild;
  const StagedTransactionsCompanion({
    this.id = const Value.absent(),
    this.periodId = const Value.absent(),
    this.rawRowIndex = const Value.absent(),
    this.splitLineIndex = const Value.absent(),
    this.datePaid = const Value.absent(),
    this.rawAccountNumber = const Value.absent(),
    this.transactionType = const Value.absent(),
    this.transactionDetails = const Value.absent(),
    this.merchantName = const Value.absent(),
    this.category = const Value.absent(),
    this.rawAmount = const Value.absent(),
    this.balance = const Value.absent(),
    this.processedOn = const Value.absent(),
    this.accountId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.providerId = const Value.absent(),
    this.serviceId = const Value.absent(),
    this.mappingRuleId = const Value.absent(),
    this.description = const Value.absent(),
    this.referenceNumber = const Value.absent(),
    this.amount = const Value.absent(),
    this.isDropped = const Value.absent(),
    this.isUnmapped = const Value.absent(),
    this.needsManualReview = const Value.absent(),
    this.isSplitChild = const Value.absent(),
  });
  StagedTransactionsCompanion.insert({
    this.id = const Value.absent(),
    required int periodId,
    required int rawRowIndex,
    this.splitLineIndex = const Value.absent(),
    required DateTime datePaid,
    required String rawAccountNumber,
    required String transactionType,
    required String transactionDetails,
    this.merchantName = const Value.absent(),
    this.category = const Value.absent(),
    required double rawAmount,
    this.balance = const Value.absent(),
    this.processedOn = const Value.absent(),
    this.accountId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.providerId = const Value.absent(),
    this.serviceId = const Value.absent(),
    this.mappingRuleId = const Value.absent(),
    this.description = const Value.absent(),
    this.referenceNumber = const Value.absent(),
    required double amount,
    this.isDropped = const Value.absent(),
    this.isUnmapped = const Value.absent(),
    this.needsManualReview = const Value.absent(),
    this.isSplitChild = const Value.absent(),
  }) : periodId = Value(periodId),
       rawRowIndex = Value(rawRowIndex),
       datePaid = Value(datePaid),
       rawAccountNumber = Value(rawAccountNumber),
       transactionType = Value(transactionType),
       transactionDetails = Value(transactionDetails),
       rawAmount = Value(rawAmount),
       amount = Value(amount);
  static Insertable<StagedTransactionRow> custom({
    Expression<int>? id,
    Expression<int>? periodId,
    Expression<int>? rawRowIndex,
    Expression<int>? splitLineIndex,
    Expression<DateTime>? datePaid,
    Expression<String>? rawAccountNumber,
    Expression<String>? transactionType,
    Expression<String>? transactionDetails,
    Expression<String>? merchantName,
    Expression<String>? category,
    Expression<double>? rawAmount,
    Expression<double>? balance,
    Expression<DateTime>? processedOn,
    Expression<int>? accountId,
    Expression<int>? supplierId,
    Expression<int>? providerId,
    Expression<int>? serviceId,
    Expression<int>? mappingRuleId,
    Expression<String>? description,
    Expression<String>? referenceNumber,
    Expression<double>? amount,
    Expression<bool>? isDropped,
    Expression<bool>? isUnmapped,
    Expression<bool>? needsManualReview,
    Expression<bool>? isSplitChild,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (periodId != null) 'period_id': periodId,
      if (rawRowIndex != null) 'raw_row_index': rawRowIndex,
      if (splitLineIndex != null) 'split_line_index': splitLineIndex,
      if (datePaid != null) 'date_paid': datePaid,
      if (rawAccountNumber != null) 'raw_account_number': rawAccountNumber,
      if (transactionType != null) 'transaction_type': transactionType,
      if (transactionDetails != null) 'transaction_details': transactionDetails,
      if (merchantName != null) 'merchant_name': merchantName,
      if (category != null) 'category': category,
      if (rawAmount != null) 'raw_amount': rawAmount,
      if (balance != null) 'balance': balance,
      if (processedOn != null) 'processed_on': processedOn,
      if (accountId != null) 'account_id': accountId,
      if (supplierId != null) 'supplier_id': supplierId,
      if (providerId != null) 'provider_id': providerId,
      if (serviceId != null) 'service_id': serviceId,
      if (mappingRuleId != null) 'mapping_rule_id': mappingRuleId,
      if (description != null) 'description': description,
      if (referenceNumber != null) 'reference_number': referenceNumber,
      if (amount != null) 'amount': amount,
      if (isDropped != null) 'is_dropped': isDropped,
      if (isUnmapped != null) 'is_unmapped': isUnmapped,
      if (needsManualReview != null) 'needs_manual_review': needsManualReview,
      if (isSplitChild != null) 'is_split_child': isSplitChild,
    });
  }

  StagedTransactionsCompanion copyWith({
    Value<int>? id,
    Value<int>? periodId,
    Value<int>? rawRowIndex,
    Value<int>? splitLineIndex,
    Value<DateTime>? datePaid,
    Value<String>? rawAccountNumber,
    Value<String>? transactionType,
    Value<String>? transactionDetails,
    Value<String?>? merchantName,
    Value<String?>? category,
    Value<double>? rawAmount,
    Value<double?>? balance,
    Value<DateTime?>? processedOn,
    Value<int?>? accountId,
    Value<int?>? supplierId,
    Value<int?>? providerId,
    Value<int?>? serviceId,
    Value<int?>? mappingRuleId,
    Value<String?>? description,
    Value<String?>? referenceNumber,
    Value<double>? amount,
    Value<bool>? isDropped,
    Value<bool>? isUnmapped,
    Value<bool>? needsManualReview,
    Value<bool>? isSplitChild,
  }) {
    return StagedTransactionsCompanion(
      id: id ?? this.id,
      periodId: periodId ?? this.periodId,
      rawRowIndex: rawRowIndex ?? this.rawRowIndex,
      splitLineIndex: splitLineIndex ?? this.splitLineIndex,
      datePaid: datePaid ?? this.datePaid,
      rawAccountNumber: rawAccountNumber ?? this.rawAccountNumber,
      transactionType: transactionType ?? this.transactionType,
      transactionDetails: transactionDetails ?? this.transactionDetails,
      merchantName: merchantName ?? this.merchantName,
      category: category ?? this.category,
      rawAmount: rawAmount ?? this.rawAmount,
      balance: balance ?? this.balance,
      processedOn: processedOn ?? this.processedOn,
      accountId: accountId ?? this.accountId,
      supplierId: supplierId ?? this.supplierId,
      providerId: providerId ?? this.providerId,
      serviceId: serviceId ?? this.serviceId,
      mappingRuleId: mappingRuleId ?? this.mappingRuleId,
      description: description ?? this.description,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      amount: amount ?? this.amount,
      isDropped: isDropped ?? this.isDropped,
      isUnmapped: isUnmapped ?? this.isUnmapped,
      needsManualReview: needsManualReview ?? this.needsManualReview,
      isSplitChild: isSplitChild ?? this.isSplitChild,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (periodId.present) {
      map['period_id'] = Variable<int>(periodId.value);
    }
    if (rawRowIndex.present) {
      map['raw_row_index'] = Variable<int>(rawRowIndex.value);
    }
    if (splitLineIndex.present) {
      map['split_line_index'] = Variable<int>(splitLineIndex.value);
    }
    if (datePaid.present) {
      map['date_paid'] = Variable<DateTime>(datePaid.value);
    }
    if (rawAccountNumber.present) {
      map['raw_account_number'] = Variable<String>(rawAccountNumber.value);
    }
    if (transactionType.present) {
      map['transaction_type'] = Variable<String>(transactionType.value);
    }
    if (transactionDetails.present) {
      map['transaction_details'] = Variable<String>(transactionDetails.value);
    }
    if (merchantName.present) {
      map['merchant_name'] = Variable<String>(merchantName.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (rawAmount.present) {
      map['raw_amount'] = Variable<double>(rawAmount.value);
    }
    if (balance.present) {
      map['balance'] = Variable<double>(balance.value);
    }
    if (processedOn.present) {
      map['processed_on'] = Variable<DateTime>(processedOn.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<int>(supplierId.value);
    }
    if (providerId.present) {
      map['provider_id'] = Variable<int>(providerId.value);
    }
    if (serviceId.present) {
      map['service_id'] = Variable<int>(serviceId.value);
    }
    if (mappingRuleId.present) {
      map['mapping_rule_id'] = Variable<int>(mappingRuleId.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (referenceNumber.present) {
      map['reference_number'] = Variable<String>(referenceNumber.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (isDropped.present) {
      map['is_dropped'] = Variable<bool>(isDropped.value);
    }
    if (isUnmapped.present) {
      map['is_unmapped'] = Variable<bool>(isUnmapped.value);
    }
    if (needsManualReview.present) {
      map['needs_manual_review'] = Variable<bool>(needsManualReview.value);
    }
    if (isSplitChild.present) {
      map['is_split_child'] = Variable<bool>(isSplitChild.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StagedTransactionsCompanion(')
          ..write('id: $id, ')
          ..write('periodId: $periodId, ')
          ..write('rawRowIndex: $rawRowIndex, ')
          ..write('splitLineIndex: $splitLineIndex, ')
          ..write('datePaid: $datePaid, ')
          ..write('rawAccountNumber: $rawAccountNumber, ')
          ..write('transactionType: $transactionType, ')
          ..write('transactionDetails: $transactionDetails, ')
          ..write('merchantName: $merchantName, ')
          ..write('category: $category, ')
          ..write('rawAmount: $rawAmount, ')
          ..write('balance: $balance, ')
          ..write('processedOn: $processedOn, ')
          ..write('accountId: $accountId, ')
          ..write('supplierId: $supplierId, ')
          ..write('providerId: $providerId, ')
          ..write('serviceId: $serviceId, ')
          ..write('mappingRuleId: $mappingRuleId, ')
          ..write('description: $description, ')
          ..write('referenceNumber: $referenceNumber, ')
          ..write('amount: $amount, ')
          ..write('isDropped: $isDropped, ')
          ..write('isUnmapped: $isUnmapped, ')
          ..write('needsManualReview: $needsManualReview, ')
          ..write('isSplitChild: $isSplitChild')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, TransactionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _periodIdMeta = const VerificationMeta(
    'periodId',
  );
  @override
  late final GeneratedColumn<int> periodId = GeneratedColumn<int>(
    'period_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES processing_periods (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _datePaidMeta = const VerificationMeta(
    'datePaid',
  );
  @override
  late final GeneratedColumn<DateTime> datePaid = GeneratedColumn<DateTime>(
    'date_paid',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateIssuedMeta = const VerificationMeta(
    'dateIssued',
  );
  @override
  late final GeneratedColumn<DateTime> dateIssued = GeneratedColumn<DateTime>(
    'date_issued',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateAppliedMeta = const VerificationMeta(
    'dateApplied',
  );
  @override
  late final GeneratedColumn<DateTime> dateApplied = GeneratedColumn<DateTime>(
    'date_applied',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<int> accountId = GeneratedColumn<int>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES accounts (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<int> supplierId = GeneratedColumn<int>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _providerIdMeta = const VerificationMeta(
    'providerId',
  );
  @override
  late final GeneratedColumn<int> providerId = GeneratedColumn<int>(
    'provider_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES providers (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _serviceIdMeta = const VerificationMeta(
    'serviceId',
  );
  @override
  late final GeneratedColumn<int> serviceId = GeneratedColumn<int>(
    'service_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES services (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _referenceNumberMeta = const VerificationMeta(
    'referenceNumber',
  );
  @override
  late final GeneratedColumn<String> referenceNumber = GeneratedColumn<String>(
    'reference_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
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
    periodId,
    datePaid,
    dateIssued,
    dateApplied,
    accountId,
    supplierId,
    providerId,
    serviceId,
    referenceNumber,
    description,
    amount,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransactionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('period_id')) {
      context.handle(
        _periodIdMeta,
        periodId.isAcceptableOrUnknown(data['period_id']!, _periodIdMeta),
      );
    }
    if (data.containsKey('date_paid')) {
      context.handle(
        _datePaidMeta,
        datePaid.isAcceptableOrUnknown(data['date_paid']!, _datePaidMeta),
      );
    } else if (isInserting) {
      context.missing(_datePaidMeta);
    }
    if (data.containsKey('date_issued')) {
      context.handle(
        _dateIssuedMeta,
        dateIssued.isAcceptableOrUnknown(data['date_issued']!, _dateIssuedMeta),
      );
    }
    if (data.containsKey('date_applied')) {
      context.handle(
        _dateAppliedMeta,
        dateApplied.isAcceptableOrUnknown(
          data['date_applied']!,
          _dateAppliedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateAppliedMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('provider_id')) {
      context.handle(
        _providerIdMeta,
        providerId.isAcceptableOrUnknown(data['provider_id']!, _providerIdMeta),
      );
    }
    if (data.containsKey('service_id')) {
      context.handle(
        _serviceIdMeta,
        serviceId.isAcceptableOrUnknown(data['service_id']!, _serviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_serviceIdMeta);
    }
    if (data.containsKey('reference_number')) {
      context.handle(
        _referenceNumberMeta,
        referenceNumber.isAcceptableOrUnknown(
          data['reference_number']!,
          _referenceNumberMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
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
  TransactionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransactionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      periodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}period_id'],
      ),
      datePaid: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_paid'],
      )!,
      dateIssued: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_issued'],
      ),
      dateApplied: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_applied'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}account_id'],
      )!,
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}supplier_id'],
      )!,
      providerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}provider_id'],
      ),
      serviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}service_id'],
      )!,
      referenceNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_number'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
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
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class TransactionRow extends DataClass implements Insertable<TransactionRow> {
  final int id;
  final int? periodId;
  final DateTime datePaid;
  final DateTime? dateIssued;
  final DateTime dateApplied;
  final int accountId;
  final int supplierId;
  final int? providerId;
  final int serviceId;
  final String? referenceNumber;
  final String? description;
  final double amount;
  final DateTime createdAt;
  final DateTime updatedAt;
  const TransactionRow({
    required this.id,
    this.periodId,
    required this.datePaid,
    this.dateIssued,
    required this.dateApplied,
    required this.accountId,
    required this.supplierId,
    this.providerId,
    required this.serviceId,
    this.referenceNumber,
    this.description,
    required this.amount,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || periodId != null) {
      map['period_id'] = Variable<int>(periodId);
    }
    map['date_paid'] = Variable<DateTime>(datePaid);
    if (!nullToAbsent || dateIssued != null) {
      map['date_issued'] = Variable<DateTime>(dateIssued);
    }
    map['date_applied'] = Variable<DateTime>(dateApplied);
    map['account_id'] = Variable<int>(accountId);
    map['supplier_id'] = Variable<int>(supplierId);
    if (!nullToAbsent || providerId != null) {
      map['provider_id'] = Variable<int>(providerId);
    }
    map['service_id'] = Variable<int>(serviceId);
    if (!nullToAbsent || referenceNumber != null) {
      map['reference_number'] = Variable<String>(referenceNumber);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['amount'] = Variable<double>(amount);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      periodId: periodId == null && nullToAbsent
          ? const Value.absent()
          : Value(periodId),
      datePaid: Value(datePaid),
      dateIssued: dateIssued == null && nullToAbsent
          ? const Value.absent()
          : Value(dateIssued),
      dateApplied: Value(dateApplied),
      accountId: Value(accountId),
      supplierId: Value(supplierId),
      providerId: providerId == null && nullToAbsent
          ? const Value.absent()
          : Value(providerId),
      serviceId: Value(serviceId),
      referenceNumber: referenceNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceNumber),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      amount: Value(amount),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TransactionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransactionRow(
      id: serializer.fromJson<int>(json['id']),
      periodId: serializer.fromJson<int?>(json['periodId']),
      datePaid: serializer.fromJson<DateTime>(json['datePaid']),
      dateIssued: serializer.fromJson<DateTime?>(json['dateIssued']),
      dateApplied: serializer.fromJson<DateTime>(json['dateApplied']),
      accountId: serializer.fromJson<int>(json['accountId']),
      supplierId: serializer.fromJson<int>(json['supplierId']),
      providerId: serializer.fromJson<int?>(json['providerId']),
      serviceId: serializer.fromJson<int>(json['serviceId']),
      referenceNumber: serializer.fromJson<String?>(json['referenceNumber']),
      description: serializer.fromJson<String?>(json['description']),
      amount: serializer.fromJson<double>(json['amount']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'periodId': serializer.toJson<int?>(periodId),
      'datePaid': serializer.toJson<DateTime>(datePaid),
      'dateIssued': serializer.toJson<DateTime?>(dateIssued),
      'dateApplied': serializer.toJson<DateTime>(dateApplied),
      'accountId': serializer.toJson<int>(accountId),
      'supplierId': serializer.toJson<int>(supplierId),
      'providerId': serializer.toJson<int?>(providerId),
      'serviceId': serializer.toJson<int>(serviceId),
      'referenceNumber': serializer.toJson<String?>(referenceNumber),
      'description': serializer.toJson<String?>(description),
      'amount': serializer.toJson<double>(amount),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TransactionRow copyWith({
    int? id,
    Value<int?> periodId = const Value.absent(),
    DateTime? datePaid,
    Value<DateTime?> dateIssued = const Value.absent(),
    DateTime? dateApplied,
    int? accountId,
    int? supplierId,
    Value<int?> providerId = const Value.absent(),
    int? serviceId,
    Value<String?> referenceNumber = const Value.absent(),
    Value<String?> description = const Value.absent(),
    double? amount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => TransactionRow(
    id: id ?? this.id,
    periodId: periodId.present ? periodId.value : this.periodId,
    datePaid: datePaid ?? this.datePaid,
    dateIssued: dateIssued.present ? dateIssued.value : this.dateIssued,
    dateApplied: dateApplied ?? this.dateApplied,
    accountId: accountId ?? this.accountId,
    supplierId: supplierId ?? this.supplierId,
    providerId: providerId.present ? providerId.value : this.providerId,
    serviceId: serviceId ?? this.serviceId,
    referenceNumber: referenceNumber.present
        ? referenceNumber.value
        : this.referenceNumber,
    description: description.present ? description.value : this.description,
    amount: amount ?? this.amount,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TransactionRow copyWithCompanion(TransactionsCompanion data) {
    return TransactionRow(
      id: data.id.present ? data.id.value : this.id,
      periodId: data.periodId.present ? data.periodId.value : this.periodId,
      datePaid: data.datePaid.present ? data.datePaid.value : this.datePaid,
      dateIssued: data.dateIssued.present
          ? data.dateIssued.value
          : this.dateIssued,
      dateApplied: data.dateApplied.present
          ? data.dateApplied.value
          : this.dateApplied,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      supplierId: data.supplierId.present
          ? data.supplierId.value
          : this.supplierId,
      providerId: data.providerId.present
          ? data.providerId.value
          : this.providerId,
      serviceId: data.serviceId.present ? data.serviceId.value : this.serviceId,
      referenceNumber: data.referenceNumber.present
          ? data.referenceNumber.value
          : this.referenceNumber,
      description: data.description.present
          ? data.description.value
          : this.description,
      amount: data.amount.present ? data.amount.value : this.amount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransactionRow(')
          ..write('id: $id, ')
          ..write('periodId: $periodId, ')
          ..write('datePaid: $datePaid, ')
          ..write('dateIssued: $dateIssued, ')
          ..write('dateApplied: $dateApplied, ')
          ..write('accountId: $accountId, ')
          ..write('supplierId: $supplierId, ')
          ..write('providerId: $providerId, ')
          ..write('serviceId: $serviceId, ')
          ..write('referenceNumber: $referenceNumber, ')
          ..write('description: $description, ')
          ..write('amount: $amount, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    periodId,
    datePaid,
    dateIssued,
    dateApplied,
    accountId,
    supplierId,
    providerId,
    serviceId,
    referenceNumber,
    description,
    amount,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransactionRow &&
          other.id == this.id &&
          other.periodId == this.periodId &&
          other.datePaid == this.datePaid &&
          other.dateIssued == this.dateIssued &&
          other.dateApplied == this.dateApplied &&
          other.accountId == this.accountId &&
          other.supplierId == this.supplierId &&
          other.providerId == this.providerId &&
          other.serviceId == this.serviceId &&
          other.referenceNumber == this.referenceNumber &&
          other.description == this.description &&
          other.amount == this.amount &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TransactionsCompanion extends UpdateCompanion<TransactionRow> {
  final Value<int> id;
  final Value<int?> periodId;
  final Value<DateTime> datePaid;
  final Value<DateTime?> dateIssued;
  final Value<DateTime> dateApplied;
  final Value<int> accountId;
  final Value<int> supplierId;
  final Value<int?> providerId;
  final Value<int> serviceId;
  final Value<String?> referenceNumber;
  final Value<String?> description;
  final Value<double> amount;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.periodId = const Value.absent(),
    this.datePaid = const Value.absent(),
    this.dateIssued = const Value.absent(),
    this.dateApplied = const Value.absent(),
    this.accountId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.providerId = const Value.absent(),
    this.serviceId = const Value.absent(),
    this.referenceNumber = const Value.absent(),
    this.description = const Value.absent(),
    this.amount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  TransactionsCompanion.insert({
    this.id = const Value.absent(),
    this.periodId = const Value.absent(),
    required DateTime datePaid,
    this.dateIssued = const Value.absent(),
    required DateTime dateApplied,
    required int accountId,
    required int supplierId,
    this.providerId = const Value.absent(),
    required int serviceId,
    this.referenceNumber = const Value.absent(),
    this.description = const Value.absent(),
    required double amount,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : datePaid = Value(datePaid),
       dateApplied = Value(dateApplied),
       accountId = Value(accountId),
       supplierId = Value(supplierId),
       serviceId = Value(serviceId),
       amount = Value(amount);
  static Insertable<TransactionRow> custom({
    Expression<int>? id,
    Expression<int>? periodId,
    Expression<DateTime>? datePaid,
    Expression<DateTime>? dateIssued,
    Expression<DateTime>? dateApplied,
    Expression<int>? accountId,
    Expression<int>? supplierId,
    Expression<int>? providerId,
    Expression<int>? serviceId,
    Expression<String>? referenceNumber,
    Expression<String>? description,
    Expression<double>? amount,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (periodId != null) 'period_id': periodId,
      if (datePaid != null) 'date_paid': datePaid,
      if (dateIssued != null) 'date_issued': dateIssued,
      if (dateApplied != null) 'date_applied': dateApplied,
      if (accountId != null) 'account_id': accountId,
      if (supplierId != null) 'supplier_id': supplierId,
      if (providerId != null) 'provider_id': providerId,
      if (serviceId != null) 'service_id': serviceId,
      if (referenceNumber != null) 'reference_number': referenceNumber,
      if (description != null) 'description': description,
      if (amount != null) 'amount': amount,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  TransactionsCompanion copyWith({
    Value<int>? id,
    Value<int?>? periodId,
    Value<DateTime>? datePaid,
    Value<DateTime?>? dateIssued,
    Value<DateTime>? dateApplied,
    Value<int>? accountId,
    Value<int>? supplierId,
    Value<int?>? providerId,
    Value<int>? serviceId,
    Value<String?>? referenceNumber,
    Value<String?>? description,
    Value<double>? amount,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return TransactionsCompanion(
      id: id ?? this.id,
      periodId: periodId ?? this.periodId,
      datePaid: datePaid ?? this.datePaid,
      dateIssued: dateIssued ?? this.dateIssued,
      dateApplied: dateApplied ?? this.dateApplied,
      accountId: accountId ?? this.accountId,
      supplierId: supplierId ?? this.supplierId,
      providerId: providerId ?? this.providerId,
      serviceId: serviceId ?? this.serviceId,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      description: description ?? this.description,
      amount: amount ?? this.amount,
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
    if (periodId.present) {
      map['period_id'] = Variable<int>(periodId.value);
    }
    if (datePaid.present) {
      map['date_paid'] = Variable<DateTime>(datePaid.value);
    }
    if (dateIssued.present) {
      map['date_issued'] = Variable<DateTime>(dateIssued.value);
    }
    if (dateApplied.present) {
      map['date_applied'] = Variable<DateTime>(dateApplied.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<int>(accountId.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<int>(supplierId.value);
    }
    if (providerId.present) {
      map['provider_id'] = Variable<int>(providerId.value);
    }
    if (serviceId.present) {
      map['service_id'] = Variable<int>(serviceId.value);
    }
    if (referenceNumber.present) {
      map['reference_number'] = Variable<String>(referenceNumber.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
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
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('periodId: $periodId, ')
          ..write('datePaid: $datePaid, ')
          ..write('dateIssued: $dateIssued, ')
          ..write('dateApplied: $dateApplied, ')
          ..write('accountId: $accountId, ')
          ..write('supplierId: $supplierId, ')
          ..write('providerId: $providerId, ')
          ..write('serviceId: $serviceId, ')
          ..write('referenceNumber: $referenceNumber, ')
          ..write('description: $description, ')
          ..write('amount: $amount, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ElectricityBillsTable extends ElectricityBills
    with TableInfo<$ElectricityBillsTable, ElectricityBillRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ElectricityBillsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _retailerMeta = const VerificationMeta(
    'retailer',
  );
  @override
  late final GeneratedColumn<String> retailer = GeneratedColumn<String>(
    'retailer',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _planNameMeta = const VerificationMeta(
    'planName',
  );
  @override
  late final GeneratedColumn<String> planName = GeneratedColumn<String>(
    'plan_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _peakAmountMeta = const VerificationMeta(
    'peakAmount',
  );
  @override
  late final GeneratedColumn<double> peakAmount = GeneratedColumn<double>(
    'peak_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _offPeakAmountMeta = const VerificationMeta(
    'offPeakAmount',
  );
  @override
  late final GeneratedColumn<double> offPeakAmount = GeneratedColumn<double>(
    'off_peak_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _shoulderAmountMeta = const VerificationMeta(
    'shoulderAmount',
  );
  @override
  late final GeneratedColumn<double> shoulderAmount = GeneratedColumn<double>(
    'shoulder_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _dailySupplyAmountMeta = const VerificationMeta(
    'dailySupplyAmount',
  );
  @override
  late final GeneratedColumn<double> dailySupplyAmount =
      GeneratedColumn<double>(
        'daily_supply_amount',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _solarExportAmountMeta = const VerificationMeta(
    'solarExportAmount',
  );
  @override
  late final GeneratedColumn<double> solarExportAmount =
      GeneratedColumn<double>(
        'solar_export_amount',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _billReliefAmountMeta = const VerificationMeta(
    'billReliefAmount',
  );
  @override
  late final GeneratedColumn<double> billReliefAmount = GeneratedColumn<double>(
    'bill_relief_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _creditNonBillableAmountMeta =
      const VerificationMeta('creditNonBillableAmount');
  @override
  late final GeneratedColumn<double> creditNonBillableAmount =
      GeneratedColumn<double>(
        'credit_non_billable_amount',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _reversedChargeAmountMeta =
      const VerificationMeta('reversedChargeAmount');
  @override
  late final GeneratedColumn<double> reversedChargeAmount =
      GeneratedColumn<double>(
        'reversed_charge_amount',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _peakKwhMeta = const VerificationMeta(
    'peakKwh',
  );
  @override
  late final GeneratedColumn<double> peakKwh = GeneratedColumn<double>(
    'peak_kwh',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _offPeakKwhMeta = const VerificationMeta(
    'offPeakKwh',
  );
  @override
  late final GeneratedColumn<double> offPeakKwh = GeneratedColumn<double>(
    'off_peak_kwh',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shoulderKwhMeta = const VerificationMeta(
    'shoulderKwh',
  );
  @override
  late final GeneratedColumn<double> shoulderKwh = GeneratedColumn<double>(
    'shoulder_kwh',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _solarExportKwhMeta = const VerificationMeta(
    'solarExportKwh',
  );
  @override
  late final GeneratedColumn<double> solarExportKwh = GeneratedColumn<double>(
    'solar_export_kwh',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    startDate,
    endDate,
    retailer,
    planName,
    peakAmount,
    offPeakAmount,
    shoulderAmount,
    dailySupplyAmount,
    solarExportAmount,
    billReliefAmount,
    creditNonBillableAmount,
    reversedChargeAmount,
    peakKwh,
    offPeakKwh,
    shoulderKwh,
    solarExportKwh,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'electricity_bills';
  @override
  VerificationContext validateIntegrity(
    Insertable<ElectricityBillRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('retailer')) {
      context.handle(
        _retailerMeta,
        retailer.isAcceptableOrUnknown(data['retailer']!, _retailerMeta),
      );
    }
    if (data.containsKey('plan_name')) {
      context.handle(
        _planNameMeta,
        planName.isAcceptableOrUnknown(data['plan_name']!, _planNameMeta),
      );
    }
    if (data.containsKey('peak_amount')) {
      context.handle(
        _peakAmountMeta,
        peakAmount.isAcceptableOrUnknown(data['peak_amount']!, _peakAmountMeta),
      );
    }
    if (data.containsKey('off_peak_amount')) {
      context.handle(
        _offPeakAmountMeta,
        offPeakAmount.isAcceptableOrUnknown(
          data['off_peak_amount']!,
          _offPeakAmountMeta,
        ),
      );
    }
    if (data.containsKey('shoulder_amount')) {
      context.handle(
        _shoulderAmountMeta,
        shoulderAmount.isAcceptableOrUnknown(
          data['shoulder_amount']!,
          _shoulderAmountMeta,
        ),
      );
    }
    if (data.containsKey('daily_supply_amount')) {
      context.handle(
        _dailySupplyAmountMeta,
        dailySupplyAmount.isAcceptableOrUnknown(
          data['daily_supply_amount']!,
          _dailySupplyAmountMeta,
        ),
      );
    }
    if (data.containsKey('solar_export_amount')) {
      context.handle(
        _solarExportAmountMeta,
        solarExportAmount.isAcceptableOrUnknown(
          data['solar_export_amount']!,
          _solarExportAmountMeta,
        ),
      );
    }
    if (data.containsKey('bill_relief_amount')) {
      context.handle(
        _billReliefAmountMeta,
        billReliefAmount.isAcceptableOrUnknown(
          data['bill_relief_amount']!,
          _billReliefAmountMeta,
        ),
      );
    }
    if (data.containsKey('credit_non_billable_amount')) {
      context.handle(
        _creditNonBillableAmountMeta,
        creditNonBillableAmount.isAcceptableOrUnknown(
          data['credit_non_billable_amount']!,
          _creditNonBillableAmountMeta,
        ),
      );
    }
    if (data.containsKey('reversed_charge_amount')) {
      context.handle(
        _reversedChargeAmountMeta,
        reversedChargeAmount.isAcceptableOrUnknown(
          data['reversed_charge_amount']!,
          _reversedChargeAmountMeta,
        ),
      );
    }
    if (data.containsKey('peak_kwh')) {
      context.handle(
        _peakKwhMeta,
        peakKwh.isAcceptableOrUnknown(data['peak_kwh']!, _peakKwhMeta),
      );
    }
    if (data.containsKey('off_peak_kwh')) {
      context.handle(
        _offPeakKwhMeta,
        offPeakKwh.isAcceptableOrUnknown(
          data['off_peak_kwh']!,
          _offPeakKwhMeta,
        ),
      );
    }
    if (data.containsKey('shoulder_kwh')) {
      context.handle(
        _shoulderKwhMeta,
        shoulderKwh.isAcceptableOrUnknown(
          data['shoulder_kwh']!,
          _shoulderKwhMeta,
        ),
      );
    }
    if (data.containsKey('solar_export_kwh')) {
      context.handle(
        _solarExportKwhMeta,
        solarExportKwh.isAcceptableOrUnknown(
          data['solar_export_kwh']!,
          _solarExportKwhMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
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
  ElectricityBillRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ElectricityBillRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      )!,
      retailer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}retailer'],
      ),
      planName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_name'],
      ),
      peakAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peak_amount'],
      )!,
      offPeakAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}off_peak_amount'],
      )!,
      shoulderAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}shoulder_amount'],
      )!,
      dailySupplyAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}daily_supply_amount'],
      )!,
      solarExportAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}solar_export_amount'],
      )!,
      billReliefAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bill_relief_amount'],
      )!,
      creditNonBillableAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_non_billable_amount'],
      )!,
      reversedChargeAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}reversed_charge_amount'],
      )!,
      peakKwh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peak_kwh'],
      ),
      offPeakKwh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}off_peak_kwh'],
      ),
      shoulderKwh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}shoulder_kwh'],
      ),
      solarExportKwh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}solar_export_kwh'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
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
  $ElectricityBillsTable createAlias(String alias) {
    return $ElectricityBillsTable(attachedDatabase, alias);
  }
}

class ElectricityBillRow extends DataClass
    implements Insertable<ElectricityBillRow> {
  final int id;
  final DateTime startDate;
  final DateTime endDate;
  final String? retailer;
  final String? planName;
  final double peakAmount;
  final double offPeakAmount;
  final double shoulderAmount;
  final double dailySupplyAmount;
  final double solarExportAmount;
  final double billReliefAmount;
  final double creditNonBillableAmount;
  final double reversedChargeAmount;
  final double? peakKwh;
  final double? offPeakKwh;
  final double? shoulderKwh;
  final double? solarExportKwh;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ElectricityBillRow({
    required this.id,
    required this.startDate,
    required this.endDate,
    this.retailer,
    this.planName,
    required this.peakAmount,
    required this.offPeakAmount,
    required this.shoulderAmount,
    required this.dailySupplyAmount,
    required this.solarExportAmount,
    required this.billReliefAmount,
    required this.creditNonBillableAmount,
    required this.reversedChargeAmount,
    this.peakKwh,
    this.offPeakKwh,
    this.shoulderKwh,
    this.solarExportKwh,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    if (!nullToAbsent || retailer != null) {
      map['retailer'] = Variable<String>(retailer);
    }
    if (!nullToAbsent || planName != null) {
      map['plan_name'] = Variable<String>(planName);
    }
    map['peak_amount'] = Variable<double>(peakAmount);
    map['off_peak_amount'] = Variable<double>(offPeakAmount);
    map['shoulder_amount'] = Variable<double>(shoulderAmount);
    map['daily_supply_amount'] = Variable<double>(dailySupplyAmount);
    map['solar_export_amount'] = Variable<double>(solarExportAmount);
    map['bill_relief_amount'] = Variable<double>(billReliefAmount);
    map['credit_non_billable_amount'] = Variable<double>(
      creditNonBillableAmount,
    );
    map['reversed_charge_amount'] = Variable<double>(reversedChargeAmount);
    if (!nullToAbsent || peakKwh != null) {
      map['peak_kwh'] = Variable<double>(peakKwh);
    }
    if (!nullToAbsent || offPeakKwh != null) {
      map['off_peak_kwh'] = Variable<double>(offPeakKwh);
    }
    if (!nullToAbsent || shoulderKwh != null) {
      map['shoulder_kwh'] = Variable<double>(shoulderKwh);
    }
    if (!nullToAbsent || solarExportKwh != null) {
      map['solar_export_kwh'] = Variable<double>(solarExportKwh);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ElectricityBillsCompanion toCompanion(bool nullToAbsent) {
    return ElectricityBillsCompanion(
      id: Value(id),
      startDate: Value(startDate),
      endDate: Value(endDate),
      retailer: retailer == null && nullToAbsent
          ? const Value.absent()
          : Value(retailer),
      planName: planName == null && nullToAbsent
          ? const Value.absent()
          : Value(planName),
      peakAmount: Value(peakAmount),
      offPeakAmount: Value(offPeakAmount),
      shoulderAmount: Value(shoulderAmount),
      dailySupplyAmount: Value(dailySupplyAmount),
      solarExportAmount: Value(solarExportAmount),
      billReliefAmount: Value(billReliefAmount),
      creditNonBillableAmount: Value(creditNonBillableAmount),
      reversedChargeAmount: Value(reversedChargeAmount),
      peakKwh: peakKwh == null && nullToAbsent
          ? const Value.absent()
          : Value(peakKwh),
      offPeakKwh: offPeakKwh == null && nullToAbsent
          ? const Value.absent()
          : Value(offPeakKwh),
      shoulderKwh: shoulderKwh == null && nullToAbsent
          ? const Value.absent()
          : Value(shoulderKwh),
      solarExportKwh: solarExportKwh == null && nullToAbsent
          ? const Value.absent()
          : Value(solarExportKwh),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ElectricityBillRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ElectricityBillRow(
      id: serializer.fromJson<int>(json['id']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      retailer: serializer.fromJson<String?>(json['retailer']),
      planName: serializer.fromJson<String?>(json['planName']),
      peakAmount: serializer.fromJson<double>(json['peakAmount']),
      offPeakAmount: serializer.fromJson<double>(json['offPeakAmount']),
      shoulderAmount: serializer.fromJson<double>(json['shoulderAmount']),
      dailySupplyAmount: serializer.fromJson<double>(json['dailySupplyAmount']),
      solarExportAmount: serializer.fromJson<double>(json['solarExportAmount']),
      billReliefAmount: serializer.fromJson<double>(json['billReliefAmount']),
      creditNonBillableAmount: serializer.fromJson<double>(
        json['creditNonBillableAmount'],
      ),
      reversedChargeAmount: serializer.fromJson<double>(
        json['reversedChargeAmount'],
      ),
      peakKwh: serializer.fromJson<double?>(json['peakKwh']),
      offPeakKwh: serializer.fromJson<double?>(json['offPeakKwh']),
      shoulderKwh: serializer.fromJson<double?>(json['shoulderKwh']),
      solarExportKwh: serializer.fromJson<double?>(json['solarExportKwh']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'retailer': serializer.toJson<String?>(retailer),
      'planName': serializer.toJson<String?>(planName),
      'peakAmount': serializer.toJson<double>(peakAmount),
      'offPeakAmount': serializer.toJson<double>(offPeakAmount),
      'shoulderAmount': serializer.toJson<double>(shoulderAmount),
      'dailySupplyAmount': serializer.toJson<double>(dailySupplyAmount),
      'solarExportAmount': serializer.toJson<double>(solarExportAmount),
      'billReliefAmount': serializer.toJson<double>(billReliefAmount),
      'creditNonBillableAmount': serializer.toJson<double>(
        creditNonBillableAmount,
      ),
      'reversedChargeAmount': serializer.toJson<double>(reversedChargeAmount),
      'peakKwh': serializer.toJson<double?>(peakKwh),
      'offPeakKwh': serializer.toJson<double?>(offPeakKwh),
      'shoulderKwh': serializer.toJson<double?>(shoulderKwh),
      'solarExportKwh': serializer.toJson<double?>(solarExportKwh),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ElectricityBillRow copyWith({
    int? id,
    DateTime? startDate,
    DateTime? endDate,
    Value<String?> retailer = const Value.absent(),
    Value<String?> planName = const Value.absent(),
    double? peakAmount,
    double? offPeakAmount,
    double? shoulderAmount,
    double? dailySupplyAmount,
    double? solarExportAmount,
    double? billReliefAmount,
    double? creditNonBillableAmount,
    double? reversedChargeAmount,
    Value<double?> peakKwh = const Value.absent(),
    Value<double?> offPeakKwh = const Value.absent(),
    Value<double?> shoulderKwh = const Value.absent(),
    Value<double?> solarExportKwh = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ElectricityBillRow(
    id: id ?? this.id,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    retailer: retailer.present ? retailer.value : this.retailer,
    planName: planName.present ? planName.value : this.planName,
    peakAmount: peakAmount ?? this.peakAmount,
    offPeakAmount: offPeakAmount ?? this.offPeakAmount,
    shoulderAmount: shoulderAmount ?? this.shoulderAmount,
    dailySupplyAmount: dailySupplyAmount ?? this.dailySupplyAmount,
    solarExportAmount: solarExportAmount ?? this.solarExportAmount,
    billReliefAmount: billReliefAmount ?? this.billReliefAmount,
    creditNonBillableAmount:
        creditNonBillableAmount ?? this.creditNonBillableAmount,
    reversedChargeAmount: reversedChargeAmount ?? this.reversedChargeAmount,
    peakKwh: peakKwh.present ? peakKwh.value : this.peakKwh,
    offPeakKwh: offPeakKwh.present ? offPeakKwh.value : this.offPeakKwh,
    shoulderKwh: shoulderKwh.present ? shoulderKwh.value : this.shoulderKwh,
    solarExportKwh: solarExportKwh.present
        ? solarExportKwh.value
        : this.solarExportKwh,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ElectricityBillRow copyWithCompanion(ElectricityBillsCompanion data) {
    return ElectricityBillRow(
      id: data.id.present ? data.id.value : this.id,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      retailer: data.retailer.present ? data.retailer.value : this.retailer,
      planName: data.planName.present ? data.planName.value : this.planName,
      peakAmount: data.peakAmount.present
          ? data.peakAmount.value
          : this.peakAmount,
      offPeakAmount: data.offPeakAmount.present
          ? data.offPeakAmount.value
          : this.offPeakAmount,
      shoulderAmount: data.shoulderAmount.present
          ? data.shoulderAmount.value
          : this.shoulderAmount,
      dailySupplyAmount: data.dailySupplyAmount.present
          ? data.dailySupplyAmount.value
          : this.dailySupplyAmount,
      solarExportAmount: data.solarExportAmount.present
          ? data.solarExportAmount.value
          : this.solarExportAmount,
      billReliefAmount: data.billReliefAmount.present
          ? data.billReliefAmount.value
          : this.billReliefAmount,
      creditNonBillableAmount: data.creditNonBillableAmount.present
          ? data.creditNonBillableAmount.value
          : this.creditNonBillableAmount,
      reversedChargeAmount: data.reversedChargeAmount.present
          ? data.reversedChargeAmount.value
          : this.reversedChargeAmount,
      peakKwh: data.peakKwh.present ? data.peakKwh.value : this.peakKwh,
      offPeakKwh: data.offPeakKwh.present
          ? data.offPeakKwh.value
          : this.offPeakKwh,
      shoulderKwh: data.shoulderKwh.present
          ? data.shoulderKwh.value
          : this.shoulderKwh,
      solarExportKwh: data.solarExportKwh.present
          ? data.solarExportKwh.value
          : this.solarExportKwh,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ElectricityBillRow(')
          ..write('id: $id, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('retailer: $retailer, ')
          ..write('planName: $planName, ')
          ..write('peakAmount: $peakAmount, ')
          ..write('offPeakAmount: $offPeakAmount, ')
          ..write('shoulderAmount: $shoulderAmount, ')
          ..write('dailySupplyAmount: $dailySupplyAmount, ')
          ..write('solarExportAmount: $solarExportAmount, ')
          ..write('billReliefAmount: $billReliefAmount, ')
          ..write('creditNonBillableAmount: $creditNonBillableAmount, ')
          ..write('reversedChargeAmount: $reversedChargeAmount, ')
          ..write('peakKwh: $peakKwh, ')
          ..write('offPeakKwh: $offPeakKwh, ')
          ..write('shoulderKwh: $shoulderKwh, ')
          ..write('solarExportKwh: $solarExportKwh, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startDate,
    endDate,
    retailer,
    planName,
    peakAmount,
    offPeakAmount,
    shoulderAmount,
    dailySupplyAmount,
    solarExportAmount,
    billReliefAmount,
    creditNonBillableAmount,
    reversedChargeAmount,
    peakKwh,
    offPeakKwh,
    shoulderKwh,
    solarExportKwh,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElectricityBillRow &&
          other.id == this.id &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.retailer == this.retailer &&
          other.planName == this.planName &&
          other.peakAmount == this.peakAmount &&
          other.offPeakAmount == this.offPeakAmount &&
          other.shoulderAmount == this.shoulderAmount &&
          other.dailySupplyAmount == this.dailySupplyAmount &&
          other.solarExportAmount == this.solarExportAmount &&
          other.billReliefAmount == this.billReliefAmount &&
          other.creditNonBillableAmount == this.creditNonBillableAmount &&
          other.reversedChargeAmount == this.reversedChargeAmount &&
          other.peakKwh == this.peakKwh &&
          other.offPeakKwh == this.offPeakKwh &&
          other.shoulderKwh == this.shoulderKwh &&
          other.solarExportKwh == this.solarExportKwh &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ElectricityBillsCompanion extends UpdateCompanion<ElectricityBillRow> {
  final Value<int> id;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<String?> retailer;
  final Value<String?> planName;
  final Value<double> peakAmount;
  final Value<double> offPeakAmount;
  final Value<double> shoulderAmount;
  final Value<double> dailySupplyAmount;
  final Value<double> solarExportAmount;
  final Value<double> billReliefAmount;
  final Value<double> creditNonBillableAmount;
  final Value<double> reversedChargeAmount;
  final Value<double?> peakKwh;
  final Value<double?> offPeakKwh;
  final Value<double?> shoulderKwh;
  final Value<double?> solarExportKwh;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ElectricityBillsCompanion({
    this.id = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.retailer = const Value.absent(),
    this.planName = const Value.absent(),
    this.peakAmount = const Value.absent(),
    this.offPeakAmount = const Value.absent(),
    this.shoulderAmount = const Value.absent(),
    this.dailySupplyAmount = const Value.absent(),
    this.solarExportAmount = const Value.absent(),
    this.billReliefAmount = const Value.absent(),
    this.creditNonBillableAmount = const Value.absent(),
    this.reversedChargeAmount = const Value.absent(),
    this.peakKwh = const Value.absent(),
    this.offPeakKwh = const Value.absent(),
    this.shoulderKwh = const Value.absent(),
    this.solarExportKwh = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ElectricityBillsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startDate,
    required DateTime endDate,
    this.retailer = const Value.absent(),
    this.planName = const Value.absent(),
    this.peakAmount = const Value.absent(),
    this.offPeakAmount = const Value.absent(),
    this.shoulderAmount = const Value.absent(),
    this.dailySupplyAmount = const Value.absent(),
    this.solarExportAmount = const Value.absent(),
    this.billReliefAmount = const Value.absent(),
    this.creditNonBillableAmount = const Value.absent(),
    this.reversedChargeAmount = const Value.absent(),
    this.peakKwh = const Value.absent(),
    this.offPeakKwh = const Value.absent(),
    this.shoulderKwh = const Value.absent(),
    this.solarExportKwh = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : startDate = Value(startDate),
       endDate = Value(endDate);
  static Insertable<ElectricityBillRow> custom({
    Expression<int>? id,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? retailer,
    Expression<String>? planName,
    Expression<double>? peakAmount,
    Expression<double>? offPeakAmount,
    Expression<double>? shoulderAmount,
    Expression<double>? dailySupplyAmount,
    Expression<double>? solarExportAmount,
    Expression<double>? billReliefAmount,
    Expression<double>? creditNonBillableAmount,
    Expression<double>? reversedChargeAmount,
    Expression<double>? peakKwh,
    Expression<double>? offPeakKwh,
    Expression<double>? shoulderKwh,
    Expression<double>? solarExportKwh,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (retailer != null) 'retailer': retailer,
      if (planName != null) 'plan_name': planName,
      if (peakAmount != null) 'peak_amount': peakAmount,
      if (offPeakAmount != null) 'off_peak_amount': offPeakAmount,
      if (shoulderAmount != null) 'shoulder_amount': shoulderAmount,
      if (dailySupplyAmount != null) 'daily_supply_amount': dailySupplyAmount,
      if (solarExportAmount != null) 'solar_export_amount': solarExportAmount,
      if (billReliefAmount != null) 'bill_relief_amount': billReliefAmount,
      if (creditNonBillableAmount != null)
        'credit_non_billable_amount': creditNonBillableAmount,
      if (reversedChargeAmount != null)
        'reversed_charge_amount': reversedChargeAmount,
      if (peakKwh != null) 'peak_kwh': peakKwh,
      if (offPeakKwh != null) 'off_peak_kwh': offPeakKwh,
      if (shoulderKwh != null) 'shoulder_kwh': shoulderKwh,
      if (solarExportKwh != null) 'solar_export_kwh': solarExportKwh,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ElectricityBillsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<String?>? retailer,
    Value<String?>? planName,
    Value<double>? peakAmount,
    Value<double>? offPeakAmount,
    Value<double>? shoulderAmount,
    Value<double>? dailySupplyAmount,
    Value<double>? solarExportAmount,
    Value<double>? billReliefAmount,
    Value<double>? creditNonBillableAmount,
    Value<double>? reversedChargeAmount,
    Value<double?>? peakKwh,
    Value<double?>? offPeakKwh,
    Value<double?>? shoulderKwh,
    Value<double?>? solarExportKwh,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ElectricityBillsCompanion(
      id: id ?? this.id,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      retailer: retailer ?? this.retailer,
      planName: planName ?? this.planName,
      peakAmount: peakAmount ?? this.peakAmount,
      offPeakAmount: offPeakAmount ?? this.offPeakAmount,
      shoulderAmount: shoulderAmount ?? this.shoulderAmount,
      dailySupplyAmount: dailySupplyAmount ?? this.dailySupplyAmount,
      solarExportAmount: solarExportAmount ?? this.solarExportAmount,
      billReliefAmount: billReliefAmount ?? this.billReliefAmount,
      creditNonBillableAmount:
          creditNonBillableAmount ?? this.creditNonBillableAmount,
      reversedChargeAmount: reversedChargeAmount ?? this.reversedChargeAmount,
      peakKwh: peakKwh ?? this.peakKwh,
      offPeakKwh: offPeakKwh ?? this.offPeakKwh,
      shoulderKwh: shoulderKwh ?? this.shoulderKwh,
      solarExportKwh: solarExportKwh ?? this.solarExportKwh,
      notes: notes ?? this.notes,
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
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (retailer.present) {
      map['retailer'] = Variable<String>(retailer.value);
    }
    if (planName.present) {
      map['plan_name'] = Variable<String>(planName.value);
    }
    if (peakAmount.present) {
      map['peak_amount'] = Variable<double>(peakAmount.value);
    }
    if (offPeakAmount.present) {
      map['off_peak_amount'] = Variable<double>(offPeakAmount.value);
    }
    if (shoulderAmount.present) {
      map['shoulder_amount'] = Variable<double>(shoulderAmount.value);
    }
    if (dailySupplyAmount.present) {
      map['daily_supply_amount'] = Variable<double>(dailySupplyAmount.value);
    }
    if (solarExportAmount.present) {
      map['solar_export_amount'] = Variable<double>(solarExportAmount.value);
    }
    if (billReliefAmount.present) {
      map['bill_relief_amount'] = Variable<double>(billReliefAmount.value);
    }
    if (creditNonBillableAmount.present) {
      map['credit_non_billable_amount'] = Variable<double>(
        creditNonBillableAmount.value,
      );
    }
    if (reversedChargeAmount.present) {
      map['reversed_charge_amount'] = Variable<double>(
        reversedChargeAmount.value,
      );
    }
    if (peakKwh.present) {
      map['peak_kwh'] = Variable<double>(peakKwh.value);
    }
    if (offPeakKwh.present) {
      map['off_peak_kwh'] = Variable<double>(offPeakKwh.value);
    }
    if (shoulderKwh.present) {
      map['shoulder_kwh'] = Variable<double>(shoulderKwh.value);
    }
    if (solarExportKwh.present) {
      map['solar_export_kwh'] = Variable<double>(solarExportKwh.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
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
    return (StringBuffer('ElectricityBillsCompanion(')
          ..write('id: $id, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('retailer: $retailer, ')
          ..write('planName: $planName, ')
          ..write('peakAmount: $peakAmount, ')
          ..write('offPeakAmount: $offPeakAmount, ')
          ..write('shoulderAmount: $shoulderAmount, ')
          ..write('dailySupplyAmount: $dailySupplyAmount, ')
          ..write('solarExportAmount: $solarExportAmount, ')
          ..write('billReliefAmount: $billReliefAmount, ')
          ..write('creditNonBillableAmount: $creditNonBillableAmount, ')
          ..write('reversedChargeAmount: $reversedChargeAmount, ')
          ..write('peakKwh: $peakKwh, ')
          ..write('offPeakKwh: $offPeakKwh, ')
          ..write('shoulderKwh: $shoulderKwh, ')
          ..write('solarExportKwh: $solarExportKwh, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ElectricityBillPeriodsTable extends ElectricityBillPeriods
    with TableInfo<$ElectricityBillPeriodsTable, ElectricityBillPeriodRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ElectricityBillPeriodsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _billIdMeta = const VerificationMeta('billId');
  @override
  late final GeneratedColumn<int> billId = GeneratedColumn<int>(
    'bill_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES electricity_bills (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _segmentIndexMeta = const VerificationMeta(
    'segmentIndex',
  );
  @override
  late final GeneratedColumn<int> segmentIndex = GeneratedColumn<int>(
    'segment_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taxYearEndMeta = const VerificationMeta(
    'taxYearEnd',
  );
  @override
  late final GeneratedColumn<int> taxYearEnd = GeneratedColumn<int>(
    'tax_year_end',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _daysMeta = const VerificationMeta('days');
  @override
  late final GeneratedColumn<int> days = GeneratedColumn<int>(
    'days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peakAmountMeta = const VerificationMeta(
    'peakAmount',
  );
  @override
  late final GeneratedColumn<double> peakAmount = GeneratedColumn<double>(
    'peak_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _offPeakAmountMeta = const VerificationMeta(
    'offPeakAmount',
  );
  @override
  late final GeneratedColumn<double> offPeakAmount = GeneratedColumn<double>(
    'off_peak_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _shoulderAmountMeta = const VerificationMeta(
    'shoulderAmount',
  );
  @override
  late final GeneratedColumn<double> shoulderAmount = GeneratedColumn<double>(
    'shoulder_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _dailySupplyAmountMeta = const VerificationMeta(
    'dailySupplyAmount',
  );
  @override
  late final GeneratedColumn<double> dailySupplyAmount =
      GeneratedColumn<double>(
        'daily_supply_amount',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _solarExportAmountMeta = const VerificationMeta(
    'solarExportAmount',
  );
  @override
  late final GeneratedColumn<double> solarExportAmount =
      GeneratedColumn<double>(
        'solar_export_amount',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _billReliefAmountMeta = const VerificationMeta(
    'billReliefAmount',
  );
  @override
  late final GeneratedColumn<double> billReliefAmount = GeneratedColumn<double>(
    'bill_relief_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _creditNonBillableAmountMeta =
      const VerificationMeta('creditNonBillableAmount');
  @override
  late final GeneratedColumn<double> creditNonBillableAmount =
      GeneratedColumn<double>(
        'credit_non_billable_amount',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _reversedChargeAmountMeta =
      const VerificationMeta('reversedChargeAmount');
  @override
  late final GeneratedColumn<double> reversedChargeAmount =
      GeneratedColumn<double>(
        'reversed_charge_amount',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _peakKwhMeta = const VerificationMeta(
    'peakKwh',
  );
  @override
  late final GeneratedColumn<double> peakKwh = GeneratedColumn<double>(
    'peak_kwh',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _offPeakKwhMeta = const VerificationMeta(
    'offPeakKwh',
  );
  @override
  late final GeneratedColumn<double> offPeakKwh = GeneratedColumn<double>(
    'off_peak_kwh',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shoulderKwhMeta = const VerificationMeta(
    'shoulderKwh',
  );
  @override
  late final GeneratedColumn<double> shoulderKwh = GeneratedColumn<double>(
    'shoulder_kwh',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _solarExportKwhMeta = const VerificationMeta(
    'solarExportKwh',
  );
  @override
  late final GeneratedColumn<double> solarExportKwh = GeneratedColumn<double>(
    'solar_export_kwh',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    billId,
    segmentIndex,
    startDate,
    endDate,
    taxYearEnd,
    days,
    peakAmount,
    offPeakAmount,
    shoulderAmount,
    dailySupplyAmount,
    solarExportAmount,
    billReliefAmount,
    creditNonBillableAmount,
    reversedChargeAmount,
    peakKwh,
    offPeakKwh,
    shoulderKwh,
    solarExportKwh,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'electricity_bill_periods';
  @override
  VerificationContext validateIntegrity(
    Insertable<ElectricityBillPeriodRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bill_id')) {
      context.handle(
        _billIdMeta,
        billId.isAcceptableOrUnknown(data['bill_id']!, _billIdMeta),
      );
    } else if (isInserting) {
      context.missing(_billIdMeta);
    }
    if (data.containsKey('segment_index')) {
      context.handle(
        _segmentIndexMeta,
        segmentIndex.isAcceptableOrUnknown(
          data['segment_index']!,
          _segmentIndexMeta,
        ),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('tax_year_end')) {
      context.handle(
        _taxYearEndMeta,
        taxYearEnd.isAcceptableOrUnknown(
          data['tax_year_end']!,
          _taxYearEndMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_taxYearEndMeta);
    }
    if (data.containsKey('days')) {
      context.handle(
        _daysMeta,
        days.isAcceptableOrUnknown(data['days']!, _daysMeta),
      );
    } else if (isInserting) {
      context.missing(_daysMeta);
    }
    if (data.containsKey('peak_amount')) {
      context.handle(
        _peakAmountMeta,
        peakAmount.isAcceptableOrUnknown(data['peak_amount']!, _peakAmountMeta),
      );
    }
    if (data.containsKey('off_peak_amount')) {
      context.handle(
        _offPeakAmountMeta,
        offPeakAmount.isAcceptableOrUnknown(
          data['off_peak_amount']!,
          _offPeakAmountMeta,
        ),
      );
    }
    if (data.containsKey('shoulder_amount')) {
      context.handle(
        _shoulderAmountMeta,
        shoulderAmount.isAcceptableOrUnknown(
          data['shoulder_amount']!,
          _shoulderAmountMeta,
        ),
      );
    }
    if (data.containsKey('daily_supply_amount')) {
      context.handle(
        _dailySupplyAmountMeta,
        dailySupplyAmount.isAcceptableOrUnknown(
          data['daily_supply_amount']!,
          _dailySupplyAmountMeta,
        ),
      );
    }
    if (data.containsKey('solar_export_amount')) {
      context.handle(
        _solarExportAmountMeta,
        solarExportAmount.isAcceptableOrUnknown(
          data['solar_export_amount']!,
          _solarExportAmountMeta,
        ),
      );
    }
    if (data.containsKey('bill_relief_amount')) {
      context.handle(
        _billReliefAmountMeta,
        billReliefAmount.isAcceptableOrUnknown(
          data['bill_relief_amount']!,
          _billReliefAmountMeta,
        ),
      );
    }
    if (data.containsKey('credit_non_billable_amount')) {
      context.handle(
        _creditNonBillableAmountMeta,
        creditNonBillableAmount.isAcceptableOrUnknown(
          data['credit_non_billable_amount']!,
          _creditNonBillableAmountMeta,
        ),
      );
    }
    if (data.containsKey('reversed_charge_amount')) {
      context.handle(
        _reversedChargeAmountMeta,
        reversedChargeAmount.isAcceptableOrUnknown(
          data['reversed_charge_amount']!,
          _reversedChargeAmountMeta,
        ),
      );
    }
    if (data.containsKey('peak_kwh')) {
      context.handle(
        _peakKwhMeta,
        peakKwh.isAcceptableOrUnknown(data['peak_kwh']!, _peakKwhMeta),
      );
    }
    if (data.containsKey('off_peak_kwh')) {
      context.handle(
        _offPeakKwhMeta,
        offPeakKwh.isAcceptableOrUnknown(
          data['off_peak_kwh']!,
          _offPeakKwhMeta,
        ),
      );
    }
    if (data.containsKey('shoulder_kwh')) {
      context.handle(
        _shoulderKwhMeta,
        shoulderKwh.isAcceptableOrUnknown(
          data['shoulder_kwh']!,
          _shoulderKwhMeta,
        ),
      );
    }
    if (data.containsKey('solar_export_kwh')) {
      context.handle(
        _solarExportKwhMeta,
        solarExportKwh.isAcceptableOrUnknown(
          data['solar_export_kwh']!,
          _solarExportKwhMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ElectricityBillPeriodRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ElectricityBillPeriodRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      billId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bill_id'],
      )!,
      segmentIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}segment_index'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      )!,
      taxYearEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tax_year_end'],
      )!,
      days: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days'],
      )!,
      peakAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peak_amount'],
      )!,
      offPeakAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}off_peak_amount'],
      )!,
      shoulderAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}shoulder_amount'],
      )!,
      dailySupplyAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}daily_supply_amount'],
      )!,
      solarExportAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}solar_export_amount'],
      )!,
      billReliefAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bill_relief_amount'],
      )!,
      creditNonBillableAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_non_billable_amount'],
      )!,
      reversedChargeAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}reversed_charge_amount'],
      )!,
      peakKwh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peak_kwh'],
      ),
      offPeakKwh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}off_peak_kwh'],
      ),
      shoulderKwh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}shoulder_kwh'],
      ),
      solarExportKwh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}solar_export_kwh'],
      ),
    );
  }

  @override
  $ElectricityBillPeriodsTable createAlias(String alias) {
    return $ElectricityBillPeriodsTable(attachedDatabase, alias);
  }
}

class ElectricityBillPeriodRow extends DataClass
    implements Insertable<ElectricityBillPeriodRow> {
  final int id;
  final int billId;
  final int segmentIndex;
  final DateTime startDate;
  final DateTime endDate;
  final int taxYearEnd;
  final int days;
  final double peakAmount;
  final double offPeakAmount;
  final double shoulderAmount;
  final double dailySupplyAmount;
  final double solarExportAmount;
  final double billReliefAmount;
  final double creditNonBillableAmount;
  final double reversedChargeAmount;
  final double? peakKwh;
  final double? offPeakKwh;
  final double? shoulderKwh;
  final double? solarExportKwh;
  const ElectricityBillPeriodRow({
    required this.id,
    required this.billId,
    required this.segmentIndex,
    required this.startDate,
    required this.endDate,
    required this.taxYearEnd,
    required this.days,
    required this.peakAmount,
    required this.offPeakAmount,
    required this.shoulderAmount,
    required this.dailySupplyAmount,
    required this.solarExportAmount,
    required this.billReliefAmount,
    required this.creditNonBillableAmount,
    required this.reversedChargeAmount,
    this.peakKwh,
    this.offPeakKwh,
    this.shoulderKwh,
    this.solarExportKwh,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['bill_id'] = Variable<int>(billId);
    map['segment_index'] = Variable<int>(segmentIndex);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    map['tax_year_end'] = Variable<int>(taxYearEnd);
    map['days'] = Variable<int>(days);
    map['peak_amount'] = Variable<double>(peakAmount);
    map['off_peak_amount'] = Variable<double>(offPeakAmount);
    map['shoulder_amount'] = Variable<double>(shoulderAmount);
    map['daily_supply_amount'] = Variable<double>(dailySupplyAmount);
    map['solar_export_amount'] = Variable<double>(solarExportAmount);
    map['bill_relief_amount'] = Variable<double>(billReliefAmount);
    map['credit_non_billable_amount'] = Variable<double>(
      creditNonBillableAmount,
    );
    map['reversed_charge_amount'] = Variable<double>(reversedChargeAmount);
    if (!nullToAbsent || peakKwh != null) {
      map['peak_kwh'] = Variable<double>(peakKwh);
    }
    if (!nullToAbsent || offPeakKwh != null) {
      map['off_peak_kwh'] = Variable<double>(offPeakKwh);
    }
    if (!nullToAbsent || shoulderKwh != null) {
      map['shoulder_kwh'] = Variable<double>(shoulderKwh);
    }
    if (!nullToAbsent || solarExportKwh != null) {
      map['solar_export_kwh'] = Variable<double>(solarExportKwh);
    }
    return map;
  }

  ElectricityBillPeriodsCompanion toCompanion(bool nullToAbsent) {
    return ElectricityBillPeriodsCompanion(
      id: Value(id),
      billId: Value(billId),
      segmentIndex: Value(segmentIndex),
      startDate: Value(startDate),
      endDate: Value(endDate),
      taxYearEnd: Value(taxYearEnd),
      days: Value(days),
      peakAmount: Value(peakAmount),
      offPeakAmount: Value(offPeakAmount),
      shoulderAmount: Value(shoulderAmount),
      dailySupplyAmount: Value(dailySupplyAmount),
      solarExportAmount: Value(solarExportAmount),
      billReliefAmount: Value(billReliefAmount),
      creditNonBillableAmount: Value(creditNonBillableAmount),
      reversedChargeAmount: Value(reversedChargeAmount),
      peakKwh: peakKwh == null && nullToAbsent
          ? const Value.absent()
          : Value(peakKwh),
      offPeakKwh: offPeakKwh == null && nullToAbsent
          ? const Value.absent()
          : Value(offPeakKwh),
      shoulderKwh: shoulderKwh == null && nullToAbsent
          ? const Value.absent()
          : Value(shoulderKwh),
      solarExportKwh: solarExportKwh == null && nullToAbsent
          ? const Value.absent()
          : Value(solarExportKwh),
    );
  }

  factory ElectricityBillPeriodRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ElectricityBillPeriodRow(
      id: serializer.fromJson<int>(json['id']),
      billId: serializer.fromJson<int>(json['billId']),
      segmentIndex: serializer.fromJson<int>(json['segmentIndex']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      taxYearEnd: serializer.fromJson<int>(json['taxYearEnd']),
      days: serializer.fromJson<int>(json['days']),
      peakAmount: serializer.fromJson<double>(json['peakAmount']),
      offPeakAmount: serializer.fromJson<double>(json['offPeakAmount']),
      shoulderAmount: serializer.fromJson<double>(json['shoulderAmount']),
      dailySupplyAmount: serializer.fromJson<double>(json['dailySupplyAmount']),
      solarExportAmount: serializer.fromJson<double>(json['solarExportAmount']),
      billReliefAmount: serializer.fromJson<double>(json['billReliefAmount']),
      creditNonBillableAmount: serializer.fromJson<double>(
        json['creditNonBillableAmount'],
      ),
      reversedChargeAmount: serializer.fromJson<double>(
        json['reversedChargeAmount'],
      ),
      peakKwh: serializer.fromJson<double?>(json['peakKwh']),
      offPeakKwh: serializer.fromJson<double?>(json['offPeakKwh']),
      shoulderKwh: serializer.fromJson<double?>(json['shoulderKwh']),
      solarExportKwh: serializer.fromJson<double?>(json['solarExportKwh']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'billId': serializer.toJson<int>(billId),
      'segmentIndex': serializer.toJson<int>(segmentIndex),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'taxYearEnd': serializer.toJson<int>(taxYearEnd),
      'days': serializer.toJson<int>(days),
      'peakAmount': serializer.toJson<double>(peakAmount),
      'offPeakAmount': serializer.toJson<double>(offPeakAmount),
      'shoulderAmount': serializer.toJson<double>(shoulderAmount),
      'dailySupplyAmount': serializer.toJson<double>(dailySupplyAmount),
      'solarExportAmount': serializer.toJson<double>(solarExportAmount),
      'billReliefAmount': serializer.toJson<double>(billReliefAmount),
      'creditNonBillableAmount': serializer.toJson<double>(
        creditNonBillableAmount,
      ),
      'reversedChargeAmount': serializer.toJson<double>(reversedChargeAmount),
      'peakKwh': serializer.toJson<double?>(peakKwh),
      'offPeakKwh': serializer.toJson<double?>(offPeakKwh),
      'shoulderKwh': serializer.toJson<double?>(shoulderKwh),
      'solarExportKwh': serializer.toJson<double?>(solarExportKwh),
    };
  }

  ElectricityBillPeriodRow copyWith({
    int? id,
    int? billId,
    int? segmentIndex,
    DateTime? startDate,
    DateTime? endDate,
    int? taxYearEnd,
    int? days,
    double? peakAmount,
    double? offPeakAmount,
    double? shoulderAmount,
    double? dailySupplyAmount,
    double? solarExportAmount,
    double? billReliefAmount,
    double? creditNonBillableAmount,
    double? reversedChargeAmount,
    Value<double?> peakKwh = const Value.absent(),
    Value<double?> offPeakKwh = const Value.absent(),
    Value<double?> shoulderKwh = const Value.absent(),
    Value<double?> solarExportKwh = const Value.absent(),
  }) => ElectricityBillPeriodRow(
    id: id ?? this.id,
    billId: billId ?? this.billId,
    segmentIndex: segmentIndex ?? this.segmentIndex,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    taxYearEnd: taxYearEnd ?? this.taxYearEnd,
    days: days ?? this.days,
    peakAmount: peakAmount ?? this.peakAmount,
    offPeakAmount: offPeakAmount ?? this.offPeakAmount,
    shoulderAmount: shoulderAmount ?? this.shoulderAmount,
    dailySupplyAmount: dailySupplyAmount ?? this.dailySupplyAmount,
    solarExportAmount: solarExportAmount ?? this.solarExportAmount,
    billReliefAmount: billReliefAmount ?? this.billReliefAmount,
    creditNonBillableAmount:
        creditNonBillableAmount ?? this.creditNonBillableAmount,
    reversedChargeAmount: reversedChargeAmount ?? this.reversedChargeAmount,
    peakKwh: peakKwh.present ? peakKwh.value : this.peakKwh,
    offPeakKwh: offPeakKwh.present ? offPeakKwh.value : this.offPeakKwh,
    shoulderKwh: shoulderKwh.present ? shoulderKwh.value : this.shoulderKwh,
    solarExportKwh: solarExportKwh.present
        ? solarExportKwh.value
        : this.solarExportKwh,
  );
  ElectricityBillPeriodRow copyWithCompanion(
    ElectricityBillPeriodsCompanion data,
  ) {
    return ElectricityBillPeriodRow(
      id: data.id.present ? data.id.value : this.id,
      billId: data.billId.present ? data.billId.value : this.billId,
      segmentIndex: data.segmentIndex.present
          ? data.segmentIndex.value
          : this.segmentIndex,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      taxYearEnd: data.taxYearEnd.present
          ? data.taxYearEnd.value
          : this.taxYearEnd,
      days: data.days.present ? data.days.value : this.days,
      peakAmount: data.peakAmount.present
          ? data.peakAmount.value
          : this.peakAmount,
      offPeakAmount: data.offPeakAmount.present
          ? data.offPeakAmount.value
          : this.offPeakAmount,
      shoulderAmount: data.shoulderAmount.present
          ? data.shoulderAmount.value
          : this.shoulderAmount,
      dailySupplyAmount: data.dailySupplyAmount.present
          ? data.dailySupplyAmount.value
          : this.dailySupplyAmount,
      solarExportAmount: data.solarExportAmount.present
          ? data.solarExportAmount.value
          : this.solarExportAmount,
      billReliefAmount: data.billReliefAmount.present
          ? data.billReliefAmount.value
          : this.billReliefAmount,
      creditNonBillableAmount: data.creditNonBillableAmount.present
          ? data.creditNonBillableAmount.value
          : this.creditNonBillableAmount,
      reversedChargeAmount: data.reversedChargeAmount.present
          ? data.reversedChargeAmount.value
          : this.reversedChargeAmount,
      peakKwh: data.peakKwh.present ? data.peakKwh.value : this.peakKwh,
      offPeakKwh: data.offPeakKwh.present
          ? data.offPeakKwh.value
          : this.offPeakKwh,
      shoulderKwh: data.shoulderKwh.present
          ? data.shoulderKwh.value
          : this.shoulderKwh,
      solarExportKwh: data.solarExportKwh.present
          ? data.solarExportKwh.value
          : this.solarExportKwh,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ElectricityBillPeriodRow(')
          ..write('id: $id, ')
          ..write('billId: $billId, ')
          ..write('segmentIndex: $segmentIndex, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('taxYearEnd: $taxYearEnd, ')
          ..write('days: $days, ')
          ..write('peakAmount: $peakAmount, ')
          ..write('offPeakAmount: $offPeakAmount, ')
          ..write('shoulderAmount: $shoulderAmount, ')
          ..write('dailySupplyAmount: $dailySupplyAmount, ')
          ..write('solarExportAmount: $solarExportAmount, ')
          ..write('billReliefAmount: $billReliefAmount, ')
          ..write('creditNonBillableAmount: $creditNonBillableAmount, ')
          ..write('reversedChargeAmount: $reversedChargeAmount, ')
          ..write('peakKwh: $peakKwh, ')
          ..write('offPeakKwh: $offPeakKwh, ')
          ..write('shoulderKwh: $shoulderKwh, ')
          ..write('solarExportKwh: $solarExportKwh')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    billId,
    segmentIndex,
    startDate,
    endDate,
    taxYearEnd,
    days,
    peakAmount,
    offPeakAmount,
    shoulderAmount,
    dailySupplyAmount,
    solarExportAmount,
    billReliefAmount,
    creditNonBillableAmount,
    reversedChargeAmount,
    peakKwh,
    offPeakKwh,
    shoulderKwh,
    solarExportKwh,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElectricityBillPeriodRow &&
          other.id == this.id &&
          other.billId == this.billId &&
          other.segmentIndex == this.segmentIndex &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.taxYearEnd == this.taxYearEnd &&
          other.days == this.days &&
          other.peakAmount == this.peakAmount &&
          other.offPeakAmount == this.offPeakAmount &&
          other.shoulderAmount == this.shoulderAmount &&
          other.dailySupplyAmount == this.dailySupplyAmount &&
          other.solarExportAmount == this.solarExportAmount &&
          other.billReliefAmount == this.billReliefAmount &&
          other.creditNonBillableAmount == this.creditNonBillableAmount &&
          other.reversedChargeAmount == this.reversedChargeAmount &&
          other.peakKwh == this.peakKwh &&
          other.offPeakKwh == this.offPeakKwh &&
          other.shoulderKwh == this.shoulderKwh &&
          other.solarExportKwh == this.solarExportKwh);
}

class ElectricityBillPeriodsCompanion
    extends UpdateCompanion<ElectricityBillPeriodRow> {
  final Value<int> id;
  final Value<int> billId;
  final Value<int> segmentIndex;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<int> taxYearEnd;
  final Value<int> days;
  final Value<double> peakAmount;
  final Value<double> offPeakAmount;
  final Value<double> shoulderAmount;
  final Value<double> dailySupplyAmount;
  final Value<double> solarExportAmount;
  final Value<double> billReliefAmount;
  final Value<double> creditNonBillableAmount;
  final Value<double> reversedChargeAmount;
  final Value<double?> peakKwh;
  final Value<double?> offPeakKwh;
  final Value<double?> shoulderKwh;
  final Value<double?> solarExportKwh;
  const ElectricityBillPeriodsCompanion({
    this.id = const Value.absent(),
    this.billId = const Value.absent(),
    this.segmentIndex = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.taxYearEnd = const Value.absent(),
    this.days = const Value.absent(),
    this.peakAmount = const Value.absent(),
    this.offPeakAmount = const Value.absent(),
    this.shoulderAmount = const Value.absent(),
    this.dailySupplyAmount = const Value.absent(),
    this.solarExportAmount = const Value.absent(),
    this.billReliefAmount = const Value.absent(),
    this.creditNonBillableAmount = const Value.absent(),
    this.reversedChargeAmount = const Value.absent(),
    this.peakKwh = const Value.absent(),
    this.offPeakKwh = const Value.absent(),
    this.shoulderKwh = const Value.absent(),
    this.solarExportKwh = const Value.absent(),
  });
  ElectricityBillPeriodsCompanion.insert({
    this.id = const Value.absent(),
    required int billId,
    this.segmentIndex = const Value.absent(),
    required DateTime startDate,
    required DateTime endDate,
    required int taxYearEnd,
    required int days,
    this.peakAmount = const Value.absent(),
    this.offPeakAmount = const Value.absent(),
    this.shoulderAmount = const Value.absent(),
    this.dailySupplyAmount = const Value.absent(),
    this.solarExportAmount = const Value.absent(),
    this.billReliefAmount = const Value.absent(),
    this.creditNonBillableAmount = const Value.absent(),
    this.reversedChargeAmount = const Value.absent(),
    this.peakKwh = const Value.absent(),
    this.offPeakKwh = const Value.absent(),
    this.shoulderKwh = const Value.absent(),
    this.solarExportKwh = const Value.absent(),
  }) : billId = Value(billId),
       startDate = Value(startDate),
       endDate = Value(endDate),
       taxYearEnd = Value(taxYearEnd),
       days = Value(days);
  static Insertable<ElectricityBillPeriodRow> custom({
    Expression<int>? id,
    Expression<int>? billId,
    Expression<int>? segmentIndex,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<int>? taxYearEnd,
    Expression<int>? days,
    Expression<double>? peakAmount,
    Expression<double>? offPeakAmount,
    Expression<double>? shoulderAmount,
    Expression<double>? dailySupplyAmount,
    Expression<double>? solarExportAmount,
    Expression<double>? billReliefAmount,
    Expression<double>? creditNonBillableAmount,
    Expression<double>? reversedChargeAmount,
    Expression<double>? peakKwh,
    Expression<double>? offPeakKwh,
    Expression<double>? shoulderKwh,
    Expression<double>? solarExportKwh,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (billId != null) 'bill_id': billId,
      if (segmentIndex != null) 'segment_index': segmentIndex,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (taxYearEnd != null) 'tax_year_end': taxYearEnd,
      if (days != null) 'days': days,
      if (peakAmount != null) 'peak_amount': peakAmount,
      if (offPeakAmount != null) 'off_peak_amount': offPeakAmount,
      if (shoulderAmount != null) 'shoulder_amount': shoulderAmount,
      if (dailySupplyAmount != null) 'daily_supply_amount': dailySupplyAmount,
      if (solarExportAmount != null) 'solar_export_amount': solarExportAmount,
      if (billReliefAmount != null) 'bill_relief_amount': billReliefAmount,
      if (creditNonBillableAmount != null)
        'credit_non_billable_amount': creditNonBillableAmount,
      if (reversedChargeAmount != null)
        'reversed_charge_amount': reversedChargeAmount,
      if (peakKwh != null) 'peak_kwh': peakKwh,
      if (offPeakKwh != null) 'off_peak_kwh': offPeakKwh,
      if (shoulderKwh != null) 'shoulder_kwh': shoulderKwh,
      if (solarExportKwh != null) 'solar_export_kwh': solarExportKwh,
    });
  }

  ElectricityBillPeriodsCompanion copyWith({
    Value<int>? id,
    Value<int>? billId,
    Value<int>? segmentIndex,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<int>? taxYearEnd,
    Value<int>? days,
    Value<double>? peakAmount,
    Value<double>? offPeakAmount,
    Value<double>? shoulderAmount,
    Value<double>? dailySupplyAmount,
    Value<double>? solarExportAmount,
    Value<double>? billReliefAmount,
    Value<double>? creditNonBillableAmount,
    Value<double>? reversedChargeAmount,
    Value<double?>? peakKwh,
    Value<double?>? offPeakKwh,
    Value<double?>? shoulderKwh,
    Value<double?>? solarExportKwh,
  }) {
    return ElectricityBillPeriodsCompanion(
      id: id ?? this.id,
      billId: billId ?? this.billId,
      segmentIndex: segmentIndex ?? this.segmentIndex,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      taxYearEnd: taxYearEnd ?? this.taxYearEnd,
      days: days ?? this.days,
      peakAmount: peakAmount ?? this.peakAmount,
      offPeakAmount: offPeakAmount ?? this.offPeakAmount,
      shoulderAmount: shoulderAmount ?? this.shoulderAmount,
      dailySupplyAmount: dailySupplyAmount ?? this.dailySupplyAmount,
      solarExportAmount: solarExportAmount ?? this.solarExportAmount,
      billReliefAmount: billReliefAmount ?? this.billReliefAmount,
      creditNonBillableAmount:
          creditNonBillableAmount ?? this.creditNonBillableAmount,
      reversedChargeAmount: reversedChargeAmount ?? this.reversedChargeAmount,
      peakKwh: peakKwh ?? this.peakKwh,
      offPeakKwh: offPeakKwh ?? this.offPeakKwh,
      shoulderKwh: shoulderKwh ?? this.shoulderKwh,
      solarExportKwh: solarExportKwh ?? this.solarExportKwh,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (billId.present) {
      map['bill_id'] = Variable<int>(billId.value);
    }
    if (segmentIndex.present) {
      map['segment_index'] = Variable<int>(segmentIndex.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (taxYearEnd.present) {
      map['tax_year_end'] = Variable<int>(taxYearEnd.value);
    }
    if (days.present) {
      map['days'] = Variable<int>(days.value);
    }
    if (peakAmount.present) {
      map['peak_amount'] = Variable<double>(peakAmount.value);
    }
    if (offPeakAmount.present) {
      map['off_peak_amount'] = Variable<double>(offPeakAmount.value);
    }
    if (shoulderAmount.present) {
      map['shoulder_amount'] = Variable<double>(shoulderAmount.value);
    }
    if (dailySupplyAmount.present) {
      map['daily_supply_amount'] = Variable<double>(dailySupplyAmount.value);
    }
    if (solarExportAmount.present) {
      map['solar_export_amount'] = Variable<double>(solarExportAmount.value);
    }
    if (billReliefAmount.present) {
      map['bill_relief_amount'] = Variable<double>(billReliefAmount.value);
    }
    if (creditNonBillableAmount.present) {
      map['credit_non_billable_amount'] = Variable<double>(
        creditNonBillableAmount.value,
      );
    }
    if (reversedChargeAmount.present) {
      map['reversed_charge_amount'] = Variable<double>(
        reversedChargeAmount.value,
      );
    }
    if (peakKwh.present) {
      map['peak_kwh'] = Variable<double>(peakKwh.value);
    }
    if (offPeakKwh.present) {
      map['off_peak_kwh'] = Variable<double>(offPeakKwh.value);
    }
    if (shoulderKwh.present) {
      map['shoulder_kwh'] = Variable<double>(shoulderKwh.value);
    }
    if (solarExportKwh.present) {
      map['solar_export_kwh'] = Variable<double>(solarExportKwh.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ElectricityBillPeriodsCompanion(')
          ..write('id: $id, ')
          ..write('billId: $billId, ')
          ..write('segmentIndex: $segmentIndex, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('taxYearEnd: $taxYearEnd, ')
          ..write('days: $days, ')
          ..write('peakAmount: $peakAmount, ')
          ..write('offPeakAmount: $offPeakAmount, ')
          ..write('shoulderAmount: $shoulderAmount, ')
          ..write('dailySupplyAmount: $dailySupplyAmount, ')
          ..write('solarExportAmount: $solarExportAmount, ')
          ..write('billReliefAmount: $billReliefAmount, ')
          ..write('creditNonBillableAmount: $creditNonBillableAmount, ')
          ..write('reversedChargeAmount: $reversedChargeAmount, ')
          ..write('peakKwh: $peakKwh, ')
          ..write('offPeakKwh: $offPeakKwh, ')
          ..write('shoulderKwh: $shoulderKwh, ')
          ..write('solarExportKwh: $solarExportKwh')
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
  late final $AbsLifeTablesTable absLifeTables = $AbsLifeTablesTable(this);
  late final $LongevityAssessmentsTable longevityAssessments =
      $LongevityAssessmentsTable(this);
  late final $LongevityFactorInputsTable longevityFactorInputs =
      $LongevityFactorInputsTable(this);
  late final $AccountsTable accounts = $AccountsTable(this);
  late final $SuppliersTable suppliers = $SuppliersTable(this);
  late final $ProvidersTable providers = $ProvidersTable(this);
  late final $ServicesTable services = $ServicesTable(this);
  late final $ProcessingPeriodsTable processingPeriods =
      $ProcessingPeriodsTable(this);
  late final $DropTransactionRulesTable dropTransactionRules =
      $DropTransactionRulesTable(this);
  late final $TransactionMappingRulesTable transactionMappingRules =
      $TransactionMappingRulesTable(this);
  late final $TransactionSplitRulesTable transactionSplitRules =
      $TransactionSplitRulesTable(this);
  late final $TransactionSplitLinesTable transactionSplitLines =
      $TransactionSplitLinesTable(this);
  late final $StagedRawTransactionsTable stagedRawTransactions =
      $StagedRawTransactionsTable(this);
  late final $StagedTransactionsTable stagedTransactions =
      $StagedTransactionsTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $ElectricityBillsTable electricityBills = $ElectricityBillsTable(
    this,
  );
  late final $ElectricityBillPeriodsTable electricityBillPeriods =
      $ElectricityBillPeriodsTable(this);
  late final IncomeExpenseDao incomeExpenseDao = IncomeExpenseDao(
    this as AppDatabase,
  );
  late final ElectricityDao electricityDao = ElectricityDao(
    this as AppDatabase,
  );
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
    absLifeTables,
    longevityAssessments,
    longevityFactorInputs,
    accounts,
    suppliers,
    providers,
    services,
    processingPeriods,
    dropTransactionRules,
    transactionMappingRules,
    transactionSplitRules,
    transactionSplitLines,
    stagedRawTransactions,
    stagedTransactions,
    transactions,
    electricityBills,
    electricityBillPeriods,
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
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'members',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('longevity_assessments', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'longevity_assessments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('longevity_factor_inputs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('transaction_mapping_rules', kind: UpdateKind.update),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'providers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('transaction_mapping_rules', kind: UpdateKind.update),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'transaction_mapping_rules',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transaction_split_rules', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'transaction_split_rules',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transaction_split_lines', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'services',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transaction_split_lines', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'suppliers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transaction_split_lines', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'processing_periods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('staged_raw_transactions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'processing_periods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('staged_transactions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('staged_transactions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'suppliers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('staged_transactions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'providers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('staged_transactions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'services',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('staged_transactions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'transaction_mapping_rules',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('staged_transactions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'processing_periods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transactions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'providers',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transactions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'electricity_bills',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('electricity_bill_periods', kind: UpdateKind.delete),
      ],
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
    aliasName: 'household_profiles__id__members__household_id',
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
                  e.readTable<$HouseholdProfilesTable, HouseholdProfileRow>(
                    table,
                  ),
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
                    await $_getPrefetchedDataByColumns<
                      HouseholdProfileRow,
                      $HouseholdProfilesTable,
                      MemberRow,
                      $MembersTable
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
                      currentColumn: 'id',
                      referencedColumn: 'household_id',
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
typedef $$MembersTableCreateCompanionBuilder = MembersCompanion Function({
  Value<int> id,
  required int householdId,
  required String name,
  required DateTime dateOfBirth,
  required String biologicalSex,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$MembersTableUpdateCompanionBuilder = MembersCompanion Function({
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

  static $HouseholdProfilesTable _householdIdTable(_$AppDatabase db) => db
      .householdProfiles
      .createAlias('members__household_id__household_profiles__id');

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

  static MultiTypedResultKey<
    $LongevityAssessmentsTable,
    List<LongevityAssessmentRow>
  >
  _longevityAssessmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.longevityAssessments,
        aliasName: 'members__id__longevity_assessments__member_id',
      );

  $$LongevityAssessmentsTableProcessedTableManager
  get longevityAssessmentsRefs {
    final manager = $$LongevityAssessmentsTableTableManager(
      $_db,
      $_db.longevityAssessments,
    ).filter((f) => f.memberId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _longevityAssessmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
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

  Expression<bool> longevityAssessmentsRefs(
    Expression<bool> Function($$LongevityAssessmentsTableFilterComposer f) f,
  ) {
    final $$LongevityAssessmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.longevityAssessments,
      getReferencedColumn: (t) => t.memberId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LongevityAssessmentsTableFilterComposer(
            $db: $db,
            $table: $db.longevityAssessments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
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

  Expression<T> longevityAssessmentsRefs<T extends Object>(
    Expression<T> Function($$LongevityAssessmentsTableAnnotationComposer a) f,
  ) {
    final $$LongevityAssessmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.longevityAssessments,
          getReferencedColumn: (t) => t.memberId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LongevityAssessmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.longevityAssessments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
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
          PrefetchHooks Function({
            bool householdId,
            bool longevityAssessmentsRefs,
          })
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
                  e.readTable<$MembersTable, MemberRow>(table),
                  $$MembersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({householdId = false, longevityAssessmentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (longevityAssessmentsRefs) db.longevityAssessments,
                  ],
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
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.householdId,
                            referencedTable: $$MembersTableReferences
                                ._householdIdTable(db),
                            referencedColumn: $$MembersTableReferences
                                ._householdIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (longevityAssessmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          MemberRow,
                          $MembersTable,
                          LongevityAssessmentRow,
                          $LongevityAssessmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MembersTableReferences
                              ._longevityAssessmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MembersTableReferences(
                                db,
                                table,
                                p0,
                              ).longevityAssessmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'member_id',
                          typedResults: items,
                        ),
                    ];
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
      PrefetchHooks Function({bool householdId, bool longevityAssessmentsRefs})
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
        aliasName:
            'regulatory_rate_tables__id__regulatory_rate_values__rate_table_id',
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
                  e.readTable<
                    $RegulatoryRateTablesTable,
                    RegulatoryRateTableRow
                  >(table),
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
                    await $_getPrefetchedDataByColumns<
                      RegulatoryRateTableRow,
                      $RegulatoryRateTablesTable,
                      RegulatoryRateValueRow,
                      $RegulatoryRateValuesTable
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
                      currentColumn: 'id',
                      referencedColumn: 'rate_table_id',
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
        'regulatory_rate_values__rate_table_id__regulatory_rate_tables__id',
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
                  e.readTable<
                    $RegulatoryRateValuesTable,
                    RegulatoryRateValueRow
                  >(table),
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
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.rateTableId,
                        referencedTable: $$RegulatoryRateValuesTableReferences
                            ._rateTableIdTable(db),
                        referencedColumn: $$RegulatoryRateValuesTableReferences
                            ._rateTableIdTable(db)
                            .id,
                      ) as T;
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
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSettingRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppSettingsTable,
                    AppSettingRow
                  >(db, table, e),
                ),
              )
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
typedef $$AbsLifeTablesTableCreateCompanionBuilder =
    AbsLifeTablesCompanion Function({
      Value<int> id,
      required String tableVersion,
      required String biologicalSex,
      required int age,
      required double lx,
      required double qx,
      required double ex,
    });
typedef $$AbsLifeTablesTableUpdateCompanionBuilder =
    AbsLifeTablesCompanion Function({
      Value<int> id,
      Value<String> tableVersion,
      Value<String> biologicalSex,
      Value<int> age,
      Value<double> lx,
      Value<double> qx,
      Value<double> ex,
    });

class $$AbsLifeTablesTableFilterComposer
    extends Composer<_$AppDatabase, $AbsLifeTablesTable> {
  $$AbsLifeTablesTableFilterComposer({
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

  ColumnFilters<String> get tableVersion => $composableBuilder(
    column: $table.tableVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get biologicalSex => $composableBuilder(
    column: $table.biologicalSex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lx => $composableBuilder(
    column: $table.lx,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qx => $composableBuilder(
    column: $table.qx,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ex => $composableBuilder(
    column: $table.ex,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AbsLifeTablesTableOrderingComposer
    extends Composer<_$AppDatabase, $AbsLifeTablesTable> {
  $$AbsLifeTablesTableOrderingComposer({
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

  ColumnOrderings<String> get tableVersion => $composableBuilder(
    column: $table.tableVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get biologicalSex => $composableBuilder(
    column: $table.biologicalSex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lx => $composableBuilder(
    column: $table.lx,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qx => $composableBuilder(
    column: $table.qx,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ex => $composableBuilder(
    column: $table.ex,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AbsLifeTablesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AbsLifeTablesTable> {
  $$AbsLifeTablesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tableVersion => $composableBuilder(
    column: $table.tableVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get biologicalSex => $composableBuilder(
    column: $table.biologicalSex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<double> get lx =>
      $composableBuilder(column: $table.lx, builder: (column) => column);

  GeneratedColumn<double> get qx =>
      $composableBuilder(column: $table.qx, builder: (column) => column);

  GeneratedColumn<double> get ex =>
      $composableBuilder(column: $table.ex, builder: (column) => column);
}

class $$AbsLifeTablesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AbsLifeTablesTable,
          AbsLifeTableRow,
          $$AbsLifeTablesTableFilterComposer,
          $$AbsLifeTablesTableOrderingComposer,
          $$AbsLifeTablesTableAnnotationComposer,
          $$AbsLifeTablesTableCreateCompanionBuilder,
          $$AbsLifeTablesTableUpdateCompanionBuilder,
          (
            AbsLifeTableRow,
            BaseReferences<_$AppDatabase, $AbsLifeTablesTable, AbsLifeTableRow>,
          ),
          AbsLifeTableRow,
          PrefetchHooks Function()
        > {
  $$AbsLifeTablesTableTableManager(_$AppDatabase db, $AbsLifeTablesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AbsLifeTablesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AbsLifeTablesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AbsLifeTablesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> tableVersion = const Value.absent(),
                Value<String> biologicalSex = const Value.absent(),
                Value<int> age = const Value.absent(),
                Value<double> lx = const Value.absent(),
                Value<double> qx = const Value.absent(),
                Value<double> ex = const Value.absent(),
              }) => AbsLifeTablesCompanion(
                id: id,
                tableVersion: tableVersion,
                biologicalSex: biologicalSex,
                age: age,
                lx: lx,
                qx: qx,
                ex: ex,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String tableVersion,
                required String biologicalSex,
                required int age,
                required double lx,
                required double qx,
                required double ex,
              }) => AbsLifeTablesCompanion.insert(
                id: id,
                tableVersion: tableVersion,
                biologicalSex: biologicalSex,
                age: age,
                lx: lx,
                qx: qx,
                ex: ex,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AbsLifeTablesTable, AbsLifeTableRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AbsLifeTablesTable,
                    AbsLifeTableRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AbsLifeTablesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AbsLifeTablesTable,
      AbsLifeTableRow,
      $$AbsLifeTablesTableFilterComposer,
      $$AbsLifeTablesTableOrderingComposer,
      $$AbsLifeTablesTableAnnotationComposer,
      $$AbsLifeTablesTableCreateCompanionBuilder,
      $$AbsLifeTablesTableUpdateCompanionBuilder,
      (
        AbsLifeTableRow,
        BaseReferences<_$AppDatabase, $AbsLifeTablesTable, AbsLifeTableRow>,
      ),
      AbsLifeTableRow,
      PrefetchHooks Function()
    >;
typedef $$LongevityAssessmentsTableCreateCompanionBuilder =
    LongevityAssessmentsCompanion Function({
      Value<int> id,
      Value<int?> memberId,
      required String label,
      required int currentAge,
      required String biologicalSex,
      required String tableVersion,
      required double baselineExpectancyYears,
      required double totalAdjustmentYears,
      required double adjustedExpectancyYears,
      required int selectedPercentile,
      required double planningHorizonAge,
      Value<double?> customHorizonAge,
      Value<DateTime> assessedAt,
    });
typedef $$LongevityAssessmentsTableUpdateCompanionBuilder =
    LongevityAssessmentsCompanion Function({
      Value<int> id,
      Value<int?> memberId,
      Value<String> label,
      Value<int> currentAge,
      Value<String> biologicalSex,
      Value<String> tableVersion,
      Value<double> baselineExpectancyYears,
      Value<double> totalAdjustmentYears,
      Value<double> adjustedExpectancyYears,
      Value<int> selectedPercentile,
      Value<double> planningHorizonAge,
      Value<double?> customHorizonAge,
      Value<DateTime> assessedAt,
    });

final class $$LongevityAssessmentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LongevityAssessmentsTable,
          LongevityAssessmentRow
        > {
  $$LongevityAssessmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MembersTable _memberIdTable(_$AppDatabase db) =>
      db.members.createAlias('longevity_assessments__member_id__members__id');

  $$MembersTableProcessedTableManager? get memberId {
    final $_column = $_itemColumn<int>('member_id');
    if ($_column == null) return null;
    final manager = $$MembersTableTableManager(
      $_db,
      $_db.members,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $LongevityFactorInputsTable,
    List<LongevityFactorInputRow>
  >
  _longevityFactorInputsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.longevityFactorInputs,
        aliasName:
            'longevity_assessments__id__longevity_factor_inputs__assessment_id',
      );

  $$LongevityFactorInputsTableProcessedTableManager
  get longevityFactorInputsRefs {
    final manager = $$LongevityFactorInputsTableTableManager(
      $_db,
      $_db.longevityFactorInputs,
    ).filter((f) => f.assessmentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _longevityFactorInputsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LongevityAssessmentsTableFilterComposer
    extends Composer<_$AppDatabase, $LongevityAssessmentsTable> {
  $$LongevityAssessmentsTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentAge => $composableBuilder(
    column: $table.currentAge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get biologicalSex => $composableBuilder(
    column: $table.biologicalSex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tableVersion => $composableBuilder(
    column: $table.tableVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get baselineExpectancyYears => $composableBuilder(
    column: $table.baselineExpectancyYears,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalAdjustmentYears => $composableBuilder(
    column: $table.totalAdjustmentYears,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get adjustedExpectancyYears => $composableBuilder(
    column: $table.adjustedExpectancyYears,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selectedPercentile => $composableBuilder(
    column: $table.selectedPercentile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get planningHorizonAge => $composableBuilder(
    column: $table.planningHorizonAge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get customHorizonAge => $composableBuilder(
    column: $table.customHorizonAge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get assessedAt => $composableBuilder(
    column: $table.assessedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$MembersTableFilterComposer get memberId {
    final $$MembersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }

  Expression<bool> longevityFactorInputsRefs(
    Expression<bool> Function($$LongevityFactorInputsTableFilterComposer f) f,
  ) {
    final $$LongevityFactorInputsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.longevityFactorInputs,
          getReferencedColumn: (t) => t.assessmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LongevityFactorInputsTableFilterComposer(
                $db: $db,
                $table: $db.longevityFactorInputs,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LongevityAssessmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $LongevityAssessmentsTable> {
  $$LongevityAssessmentsTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentAge => $composableBuilder(
    column: $table.currentAge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get biologicalSex => $composableBuilder(
    column: $table.biologicalSex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tableVersion => $composableBuilder(
    column: $table.tableVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get baselineExpectancyYears => $composableBuilder(
    column: $table.baselineExpectancyYears,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalAdjustmentYears => $composableBuilder(
    column: $table.totalAdjustmentYears,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get adjustedExpectancyYears => $composableBuilder(
    column: $table.adjustedExpectancyYears,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selectedPercentile => $composableBuilder(
    column: $table.selectedPercentile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get planningHorizonAge => $composableBuilder(
    column: $table.planningHorizonAge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get customHorizonAge => $composableBuilder(
    column: $table.customHorizonAge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get assessedAt => $composableBuilder(
    column: $table.assessedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$MembersTableOrderingComposer get memberId {
    final $$MembersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableOrderingComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LongevityAssessmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LongevityAssessmentsTable> {
  $$LongevityAssessmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<int> get currentAge => $composableBuilder(
    column: $table.currentAge,
    builder: (column) => column,
  );

  GeneratedColumn<String> get biologicalSex => $composableBuilder(
    column: $table.biologicalSex,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tableVersion => $composableBuilder(
    column: $table.tableVersion,
    builder: (column) => column,
  );

  GeneratedColumn<double> get baselineExpectancyYears => $composableBuilder(
    column: $table.baselineExpectancyYears,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalAdjustmentYears => $composableBuilder(
    column: $table.totalAdjustmentYears,
    builder: (column) => column,
  );

  GeneratedColumn<double> get adjustedExpectancyYears => $composableBuilder(
    column: $table.adjustedExpectancyYears,
    builder: (column) => column,
  );

  GeneratedColumn<int> get selectedPercentile => $composableBuilder(
    column: $table.selectedPercentile,
    builder: (column) => column,
  );

  GeneratedColumn<double> get planningHorizonAge => $composableBuilder(
    column: $table.planningHorizonAge,
    builder: (column) => column,
  );

  GeneratedColumn<double> get customHorizonAge => $composableBuilder(
    column: $table.customHorizonAge,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get assessedAt => $composableBuilder(
    column: $table.assessedAt,
    builder: (column) => column,
  );

  $$MembersTableAnnotationComposer get memberId {
    final $$MembersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }

  Expression<T> longevityFactorInputsRefs<T extends Object>(
    Expression<T> Function($$LongevityFactorInputsTableAnnotationComposer a) f,
  ) {
    final $$LongevityFactorInputsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.longevityFactorInputs,
          getReferencedColumn: (t) => t.assessmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LongevityFactorInputsTableAnnotationComposer(
                $db: $db,
                $table: $db.longevityFactorInputs,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LongevityAssessmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LongevityAssessmentsTable,
          LongevityAssessmentRow,
          $$LongevityAssessmentsTableFilterComposer,
          $$LongevityAssessmentsTableOrderingComposer,
          $$LongevityAssessmentsTableAnnotationComposer,
          $$LongevityAssessmentsTableCreateCompanionBuilder,
          $$LongevityAssessmentsTableUpdateCompanionBuilder,
          (LongevityAssessmentRow, $$LongevityAssessmentsTableReferences),
          LongevityAssessmentRow,
          PrefetchHooks Function({
            bool memberId,
            bool longevityFactorInputsRefs,
          })
        > {
  $$LongevityAssessmentsTableTableManager(
    _$AppDatabase db,
    $LongevityAssessmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LongevityAssessmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LongevityAssessmentsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LongevityAssessmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> memberId = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<int> currentAge = const Value.absent(),
                Value<String> biologicalSex = const Value.absent(),
                Value<String> tableVersion = const Value.absent(),
                Value<double> baselineExpectancyYears = const Value.absent(),
                Value<double> totalAdjustmentYears = const Value.absent(),
                Value<double> adjustedExpectancyYears = const Value.absent(),
                Value<int> selectedPercentile = const Value.absent(),
                Value<double> planningHorizonAge = const Value.absent(),
                Value<double?> customHorizonAge = const Value.absent(),
                Value<DateTime> assessedAt = const Value.absent(),
              }) => LongevityAssessmentsCompanion(
                id: id,
                memberId: memberId,
                label: label,
                currentAge: currentAge,
                biologicalSex: biologicalSex,
                tableVersion: tableVersion,
                baselineExpectancyYears: baselineExpectancyYears,
                totalAdjustmentYears: totalAdjustmentYears,
                adjustedExpectancyYears: adjustedExpectancyYears,
                selectedPercentile: selectedPercentile,
                planningHorizonAge: planningHorizonAge,
                customHorizonAge: customHorizonAge,
                assessedAt: assessedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> memberId = const Value.absent(),
                required String label,
                required int currentAge,
                required String biologicalSex,
                required String tableVersion,
                required double baselineExpectancyYears,
                required double totalAdjustmentYears,
                required double adjustedExpectancyYears,
                required int selectedPercentile,
                required double planningHorizonAge,
                Value<double?> customHorizonAge = const Value.absent(),
                Value<DateTime> assessedAt = const Value.absent(),
              }) => LongevityAssessmentsCompanion.insert(
                id: id,
                memberId: memberId,
                label: label,
                currentAge: currentAge,
                biologicalSex: biologicalSex,
                tableVersion: tableVersion,
                baselineExpectancyYears: baselineExpectancyYears,
                totalAdjustmentYears: totalAdjustmentYears,
                adjustedExpectancyYears: adjustedExpectancyYears,
                selectedPercentile: selectedPercentile,
                planningHorizonAge: planningHorizonAge,
                customHorizonAge: customHorizonAge,
                assessedAt: assessedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $LongevityAssessmentsTable,
                    LongevityAssessmentRow
                  >(table),
                  $$LongevityAssessmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({memberId = false, longevityFactorInputsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (longevityFactorInputsRefs) db.longevityFactorInputs,
                  ],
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
                        if (memberId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.memberId,
                            referencedTable:
                                $$LongevityAssessmentsTableReferences
                                    ._memberIdTable(db),
                            referencedColumn:
                                $$LongevityAssessmentsTableReferences
                                    ._memberIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (longevityFactorInputsRefs)
                        await $_getPrefetchedDataByColumns<
                          LongevityAssessmentRow,
                          $LongevityAssessmentsTable,
                          LongevityFactorInputRow,
                          $LongevityFactorInputsTable
                        >(
                          currentTable: table,
                          referencedTable: $$LongevityAssessmentsTableReferences
                              ._longevityFactorInputsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LongevityAssessmentsTableReferences(
                                db,
                                table,
                                p0,
                              ).longevityFactorInputsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'assessment_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LongevityAssessmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LongevityAssessmentsTable,
      LongevityAssessmentRow,
      $$LongevityAssessmentsTableFilterComposer,
      $$LongevityAssessmentsTableOrderingComposer,
      $$LongevityAssessmentsTableAnnotationComposer,
      $$LongevityAssessmentsTableCreateCompanionBuilder,
      $$LongevityAssessmentsTableUpdateCompanionBuilder,
      (LongevityAssessmentRow, $$LongevityAssessmentsTableReferences),
      LongevityAssessmentRow,
      PrefetchHooks Function({bool memberId, bool longevityFactorInputsRefs})
    >;
typedef $$LongevityFactorInputsTableCreateCompanionBuilder =
    LongevityFactorInputsCompanion Function({
      Value<int> id,
      required int assessmentId,
      required String factorKey,
      required String selectedOptionKey,
      required double yearDelta,
    });
typedef $$LongevityFactorInputsTableUpdateCompanionBuilder =
    LongevityFactorInputsCompanion Function({
      Value<int> id,
      Value<int> assessmentId,
      Value<String> factorKey,
      Value<String> selectedOptionKey,
      Value<double> yearDelta,
    });

final class $$LongevityFactorInputsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LongevityFactorInputsTable,
          LongevityFactorInputRow
        > {
  $$LongevityFactorInputsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LongevityAssessmentsTable _assessmentIdTable(_$AppDatabase db) =>
      db.longevityAssessments.createAlias(
        'longevity_factor_inputs__assessment_id__longevity_assessments__id',
      );

  $$LongevityAssessmentsTableProcessedTableManager get assessmentId {
    final $_column = $_itemColumn<int>('assessment_id')!;

    final manager = $$LongevityAssessmentsTableTableManager(
      $_db,
      $_db.longevityAssessments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_assessmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LongevityFactorInputsTableFilterComposer
    extends Composer<_$AppDatabase, $LongevityFactorInputsTable> {
  $$LongevityFactorInputsTableFilterComposer({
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

  ColumnFilters<String> get factorKey => $composableBuilder(
    column: $table.factorKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get selectedOptionKey => $composableBuilder(
    column: $table.selectedOptionKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get yearDelta => $composableBuilder(
    column: $table.yearDelta,
    builder: (column) => ColumnFilters(column),
  );

  $$LongevityAssessmentsTableFilterComposer get assessmentId {
    final $$LongevityAssessmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.assessmentId,
      referencedTable: $db.longevityAssessments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LongevityAssessmentsTableFilterComposer(
            $db: $db,
            $table: $db.longevityAssessments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LongevityFactorInputsTableOrderingComposer
    extends Composer<_$AppDatabase, $LongevityFactorInputsTable> {
  $$LongevityFactorInputsTableOrderingComposer({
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

  ColumnOrderings<String> get factorKey => $composableBuilder(
    column: $table.factorKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get selectedOptionKey => $composableBuilder(
    column: $table.selectedOptionKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get yearDelta => $composableBuilder(
    column: $table.yearDelta,
    builder: (column) => ColumnOrderings(column),
  );

  $$LongevityAssessmentsTableOrderingComposer get assessmentId {
    final $$LongevityAssessmentsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.assessmentId,
          referencedTable: $db.longevityAssessments,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LongevityAssessmentsTableOrderingComposer(
                $db: $db,
                $table: $db.longevityAssessments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$LongevityFactorInputsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LongevityFactorInputsTable> {
  $$LongevityFactorInputsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get factorKey =>
      $composableBuilder(column: $table.factorKey, builder: (column) => column);

  GeneratedColumn<String> get selectedOptionKey => $composableBuilder(
    column: $table.selectedOptionKey,
    builder: (column) => column,
  );

  GeneratedColumn<double> get yearDelta =>
      $composableBuilder(column: $table.yearDelta, builder: (column) => column);

  $$LongevityAssessmentsTableAnnotationComposer get assessmentId {
    final $$LongevityAssessmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.assessmentId,
          referencedTable: $db.longevityAssessments,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LongevityAssessmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.longevityAssessments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$LongevityFactorInputsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LongevityFactorInputsTable,
          LongevityFactorInputRow,
          $$LongevityFactorInputsTableFilterComposer,
          $$LongevityFactorInputsTableOrderingComposer,
          $$LongevityFactorInputsTableAnnotationComposer,
          $$LongevityFactorInputsTableCreateCompanionBuilder,
          $$LongevityFactorInputsTableUpdateCompanionBuilder,
          (LongevityFactorInputRow, $$LongevityFactorInputsTableReferences),
          LongevityFactorInputRow,
          PrefetchHooks Function({bool assessmentId})
        > {
  $$LongevityFactorInputsTableTableManager(
    _$AppDatabase db,
    $LongevityFactorInputsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LongevityFactorInputsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LongevityFactorInputsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LongevityFactorInputsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> assessmentId = const Value.absent(),
                Value<String> factorKey = const Value.absent(),
                Value<String> selectedOptionKey = const Value.absent(),
                Value<double> yearDelta = const Value.absent(),
              }) => LongevityFactorInputsCompanion(
                id: id,
                assessmentId: assessmentId,
                factorKey: factorKey,
                selectedOptionKey: selectedOptionKey,
                yearDelta: yearDelta,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int assessmentId,
                required String factorKey,
                required String selectedOptionKey,
                required double yearDelta,
              }) => LongevityFactorInputsCompanion.insert(
                id: id,
                assessmentId: assessmentId,
                factorKey: factorKey,
                selectedOptionKey: selectedOptionKey,
                yearDelta: yearDelta,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $LongevityFactorInputsTable,
                    LongevityFactorInputRow
                  >(table),
                  $$LongevityFactorInputsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({assessmentId = false}) {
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
                    if (assessmentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.assessmentId,
                        referencedTable: $$LongevityFactorInputsTableReferences
                            ._assessmentIdTable(db),
                        referencedColumn: $$LongevityFactorInputsTableReferences
                            ._assessmentIdTable(db)
                            .id,
                      ) as T;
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

typedef $$LongevityFactorInputsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LongevityFactorInputsTable,
      LongevityFactorInputRow,
      $$LongevityFactorInputsTableFilterComposer,
      $$LongevityFactorInputsTableOrderingComposer,
      $$LongevityFactorInputsTableAnnotationComposer,
      $$LongevityFactorInputsTableCreateCompanionBuilder,
      $$LongevityFactorInputsTableUpdateCompanionBuilder,
      (LongevityFactorInputRow, $$LongevityFactorInputsTableReferences),
      LongevityFactorInputRow,
      PrefetchHooks Function({bool assessmentId})
    >;
typedef $$AccountsTableCreateCompanionBuilder = AccountsCompanion Function({
  Value<int> id,
  required String accountNumber,
  required String accountName,
  Value<String> institution,
  Value<String> accountType,
  Value<bool> isActive,
  Value<bool> isSystemUnknown,
});
typedef $$AccountsTableUpdateCompanionBuilder = AccountsCompanion Function({
  Value<int> id,
  Value<String> accountNumber,
  Value<String> accountName,
  Value<String> institution,
  Value<String> accountType,
  Value<bool> isActive,
  Value<bool> isSystemUnknown,
});

final class $$AccountsTableReferences
    extends BaseReferences<_$AppDatabase, $AccountsTable, AccountRow> {
  $$AccountsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $TransactionMappingRulesTable,
    List<TransactionMappingRuleRow>
  >
  _transactionMappingRulesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transactionMappingRules,
        aliasName: 'accounts__id__transaction_mapping_rules__account_id',
      );

  $$TransactionMappingRulesTableProcessedTableManager
  get transactionMappingRulesRefs {
    final manager = $$TransactionMappingRulesTableTableManager(
      $_db,
      $_db.transactionMappingRules,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transactionMappingRulesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $StagedTransactionsTable,
    List<StagedTransactionRow>
  >
  _stagedTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.stagedTransactions,
        aliasName: 'accounts__id__staged_transactions__account_id',
      );

  $$StagedTransactionsTableProcessedTableManager get stagedTransactionsRefs {
    final manager = $$StagedTransactionsTableTableManager(
      $_db,
      $_db.stagedTransactions,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _stagedTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<TransactionRow>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'accounts__id__transactions__account_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.accountId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AccountsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableFilterComposer({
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

  ColumnFilters<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountName => $composableBuilder(
    column: $table.accountName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get institution => $composableBuilder(
    column: $table.institution,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountType => $composableBuilder(
    column: $table.accountType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSystemUnknown => $composableBuilder(
    column: $table.isSystemUnknown,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transactionMappingRulesRefs(
    Expression<bool> Function($$TransactionMappingRulesTableFilterComposer f) f,
  ) {
    final $$TransactionMappingRulesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.accountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableFilterComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> stagedTransactionsRefs(
    Expression<bool> Function($$StagedTransactionsTableFilterComposer f) f,
  ) {
    final $$StagedTransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stagedTransactions,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StagedTransactionsTableFilterComposer(
            $db: $db,
            $table: $db.stagedTransactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableOrderingComposer({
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

  ColumnOrderings<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountName => $composableBuilder(
    column: $table.accountName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get institution => $composableBuilder(
    column: $table.institution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountType => $composableBuilder(
    column: $table.accountType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSystemUnknown => $composableBuilder(
    column: $table.isSystemUnknown,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsTable> {
  $$AccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get accountName => $composableBuilder(
    column: $table.accountName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get institution => $composableBuilder(
    column: $table.institution,
    builder: (column) => column,
  );

  GeneratedColumn<String> get accountType => $composableBuilder(
    column: $table.accountType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<bool> get isSystemUnknown => $composableBuilder(
    column: $table.isSystemUnknown,
    builder: (column) => column,
  );

  Expression<T> transactionMappingRulesRefs<T extends Object>(
    Expression<T> Function($$TransactionMappingRulesTableAnnotationComposer a)
    f,
  ) {
    final $$TransactionMappingRulesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.accountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableAnnotationComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> stagedTransactionsRefs<T extends Object>(
    Expression<T> Function($$StagedTransactionsTableAnnotationComposer a) f,
  ) {
    final $$StagedTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.stagedTransactions,
          getReferencedColumn: (t) => t.accountId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StagedTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.stagedTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.accountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountsTable,
          AccountRow,
          $$AccountsTableFilterComposer,
          $$AccountsTableOrderingComposer,
          $$AccountsTableAnnotationComposer,
          $$AccountsTableCreateCompanionBuilder,
          $$AccountsTableUpdateCompanionBuilder,
          (AccountRow, $$AccountsTableReferences),
          AccountRow,
          PrefetchHooks Function({
            bool transactionMappingRulesRefs,
            bool stagedTransactionsRefs,
            bool transactionsRefs,
          })
        > {
  $$AccountsTableTableManager(_$AppDatabase db, $AccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> accountNumber = const Value.absent(),
                Value<String> accountName = const Value.absent(),
                Value<String> institution = const Value.absent(),
                Value<String> accountType = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isSystemUnknown = const Value.absent(),
              }) => AccountsCompanion(
                id: id,
                accountNumber: accountNumber,
                accountName: accountName,
                institution: institution,
                accountType: accountType,
                isActive: isActive,
                isSystemUnknown: isSystemUnknown,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String accountNumber,
                required String accountName,
                Value<String> institution = const Value.absent(),
                Value<String> accountType = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isSystemUnknown = const Value.absent(),
              }) => AccountsCompanion.insert(
                id: id,
                accountNumber: accountNumber,
                accountName: accountName,
                institution: institution,
                accountType: accountType,
                isActive: isActive,
                isSystemUnknown: isSystemUnknown,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountsTable, AccountRow>(table),
                  $$AccountsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                transactionMappingRulesRefs = false,
                stagedTransactionsRefs = false,
                transactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transactionMappingRulesRefs) db.transactionMappingRules,
                    if (stagedTransactionsRefs) db.stagedTransactions,
                    if (transactionsRefs) db.transactions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transactionMappingRulesRefs)
                        await $_getPrefetchedDataByColumns<
                          AccountRow,
                          $AccountsTable,
                          TransactionMappingRuleRow,
                          $TransactionMappingRulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._transactionMappingRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionMappingRulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'account_id',
                          typedResults: items,
                        ),
                      if (stagedTransactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          AccountRow,
                          $AccountsTable,
                          StagedTransactionRow,
                          $StagedTransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._stagedTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).stagedTransactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'account_id',
                          typedResults: items,
                        ),
                      if (transactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          AccountRow,
                          $AccountsTable,
                          TransactionRow,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AccountsTableReferences
                              ._transactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AccountsTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'account_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountsTable,
      AccountRow,
      $$AccountsTableFilterComposer,
      $$AccountsTableOrderingComposer,
      $$AccountsTableAnnotationComposer,
      $$AccountsTableCreateCompanionBuilder,
      $$AccountsTableUpdateCompanionBuilder,
      (AccountRow, $$AccountsTableReferences),
      AccountRow,
      PrefetchHooks Function({
        bool transactionMappingRulesRefs,
        bool stagedTransactionsRefs,
        bool transactionsRefs,
      })
    >;
typedef $$SuppliersTableCreateCompanionBuilder = SuppliersCompanion Function({
  Value<int> id,
  required String name,
  Value<bool> isSystemUnknown,
});
typedef $$SuppliersTableUpdateCompanionBuilder = SuppliersCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<bool> isSystemUnknown,
});

final class $$SuppliersTableReferences
    extends BaseReferences<_$AppDatabase, $SuppliersTable, SupplierRow> {
  $$SuppliersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $TransactionMappingRulesTable,
    List<TransactionMappingRuleRow>
  >
  _transactionMappingRulesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transactionMappingRules,
        aliasName: 'suppliers__id__transaction_mapping_rules__supplier_id',
      );

  $$TransactionMappingRulesTableProcessedTableManager
  get transactionMappingRulesRefs {
    final manager = $$TransactionMappingRulesTableTableManager(
      $_db,
      $_db.transactionMappingRules,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transactionMappingRulesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $TransactionSplitLinesTable,
    List<TransactionSplitLineRow>
  >
  _transactionSplitLinesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transactionSplitLines,
        aliasName:
            'suppliers__id__transaction_split_lines__supplier_id_override',
      );

  $$TransactionSplitLinesTableProcessedTableManager
  get transactionSplitLinesRefs {
    final manager =
        $$TransactionSplitLinesTableTableManager(
          $_db,
          $_db.transactionSplitLines,
        ).filter(
          (f) => f.supplierIdOverride.id.sqlEquals($_itemColumn<int>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _transactionSplitLinesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $StagedTransactionsTable,
    List<StagedTransactionRow>
  >
  _stagedTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.stagedTransactions,
        aliasName: 'suppliers__id__staged_transactions__supplier_id',
      );

  $$StagedTransactionsTableProcessedTableManager get stagedTransactionsRefs {
    final manager = $$StagedTransactionsTableTableManager(
      $_db,
      $_db.stagedTransactions,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _stagedTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<TransactionRow>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'suppliers__id__transactions__supplier_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SuppliersTableFilterComposer
    extends Composer<_$AppDatabase, $SuppliersTable> {
  $$SuppliersTableFilterComposer({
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

  ColumnFilters<bool> get isSystemUnknown => $composableBuilder(
    column: $table.isSystemUnknown,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transactionMappingRulesRefs(
    Expression<bool> Function($$TransactionMappingRulesTableFilterComposer f) f,
  ) {
    final $$TransactionMappingRulesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableFilterComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> transactionSplitLinesRefs(
    Expression<bool> Function($$TransactionSplitLinesTableFilterComposer f) f,
  ) {
    final $$TransactionSplitLinesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionSplitLines,
          getReferencedColumn: (t) => t.supplierIdOverride,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionSplitLinesTableFilterComposer(
                $db: $db,
                $table: $db.transactionSplitLines,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> stagedTransactionsRefs(
    Expression<bool> Function($$StagedTransactionsTableFilterComposer f) f,
  ) {
    final $$StagedTransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stagedTransactions,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StagedTransactionsTableFilterComposer(
            $db: $db,
            $table: $db.stagedTransactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SuppliersTableOrderingComposer
    extends Composer<_$AppDatabase, $SuppliersTable> {
  $$SuppliersTableOrderingComposer({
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

  ColumnOrderings<bool> get isSystemUnknown => $composableBuilder(
    column: $table.isSystemUnknown,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SuppliersTableAnnotationComposer
    extends Composer<_$AppDatabase, $SuppliersTable> {
  $$SuppliersTableAnnotationComposer({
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

  GeneratedColumn<bool> get isSystemUnknown => $composableBuilder(
    column: $table.isSystemUnknown,
    builder: (column) => column,
  );

  Expression<T> transactionMappingRulesRefs<T extends Object>(
    Expression<T> Function($$TransactionMappingRulesTableAnnotationComposer a)
    f,
  ) {
    final $$TransactionMappingRulesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableAnnotationComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> transactionSplitLinesRefs<T extends Object>(
    Expression<T> Function($$TransactionSplitLinesTableAnnotationComposer a) f,
  ) {
    final $$TransactionSplitLinesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionSplitLines,
          getReferencedColumn: (t) => t.supplierIdOverride,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionSplitLinesTableAnnotationComposer(
                $db: $db,
                $table: $db.transactionSplitLines,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> stagedTransactionsRefs<T extends Object>(
    Expression<T> Function($$StagedTransactionsTableAnnotationComposer a) f,
  ) {
    final $$StagedTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.stagedTransactions,
          getReferencedColumn: (t) => t.supplierId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StagedTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.stagedTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SuppliersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SuppliersTable,
          SupplierRow,
          $$SuppliersTableFilterComposer,
          $$SuppliersTableOrderingComposer,
          $$SuppliersTableAnnotationComposer,
          $$SuppliersTableCreateCompanionBuilder,
          $$SuppliersTableUpdateCompanionBuilder,
          (SupplierRow, $$SuppliersTableReferences),
          SupplierRow,
          PrefetchHooks Function({
            bool transactionMappingRulesRefs,
            bool transactionSplitLinesRefs,
            bool stagedTransactionsRefs,
            bool transactionsRefs,
          })
        > {
  $$SuppliersTableTableManager(_$AppDatabase db, $SuppliersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SuppliersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SuppliersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SuppliersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isSystemUnknown = const Value.absent(),
              }) => SuppliersCompanion(
                id: id,
                name: name,
                isSystemUnknown: isSystemUnknown,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<bool> isSystemUnknown = const Value.absent(),
              }) => SuppliersCompanion.insert(
                id: id,
                name: name,
                isSystemUnknown: isSystemUnknown,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SuppliersTable, SupplierRow>(table),
                  $$SuppliersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                transactionMappingRulesRefs = false,
                transactionSplitLinesRefs = false,
                stagedTransactionsRefs = false,
                transactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transactionMappingRulesRefs) db.transactionMappingRules,
                    if (transactionSplitLinesRefs) db.transactionSplitLines,
                    if (stagedTransactionsRefs) db.stagedTransactions,
                    if (transactionsRefs) db.transactions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transactionMappingRulesRefs)
                        await $_getPrefetchedDataByColumns<
                          SupplierRow,
                          $SuppliersTable,
                          TransactionMappingRuleRow,
                          $TransactionMappingRulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SuppliersTableReferences
                              ._transactionMappingRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SuppliersTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionMappingRulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'supplier_id',
                          typedResults: items,
                        ),
                      if (transactionSplitLinesRefs)
                        await $_getPrefetchedDataByColumns<
                          SupplierRow,
                          $SuppliersTable,
                          TransactionSplitLineRow,
                          $TransactionSplitLinesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SuppliersTableReferences
                              ._transactionSplitLinesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SuppliersTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionSplitLinesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'supplier_id_override',
                          typedResults: items,
                        ),
                      if (stagedTransactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          SupplierRow,
                          $SuppliersTable,
                          StagedTransactionRow,
                          $StagedTransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SuppliersTableReferences
                              ._stagedTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SuppliersTableReferences(
                                db,
                                table,
                                p0,
                              ).stagedTransactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'supplier_id',
                          typedResults: items,
                        ),
                      if (transactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          SupplierRow,
                          $SuppliersTable,
                          TransactionRow,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SuppliersTableReferences
                              ._transactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SuppliersTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'supplier_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SuppliersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SuppliersTable,
      SupplierRow,
      $$SuppliersTableFilterComposer,
      $$SuppliersTableOrderingComposer,
      $$SuppliersTableAnnotationComposer,
      $$SuppliersTableCreateCompanionBuilder,
      $$SuppliersTableUpdateCompanionBuilder,
      (SupplierRow, $$SuppliersTableReferences),
      SupplierRow,
      PrefetchHooks Function({
        bool transactionMappingRulesRefs,
        bool transactionSplitLinesRefs,
        bool stagedTransactionsRefs,
        bool transactionsRefs,
      })
    >;
typedef $$ProvidersTableCreateCompanionBuilder = ProvidersCompanion Function({
  Value<int> id,
  required String name,
});
typedef $$ProvidersTableUpdateCompanionBuilder = ProvidersCompanion Function({
  Value<int> id,
  Value<String> name,
});

final class $$ProvidersTableReferences
    extends BaseReferences<_$AppDatabase, $ProvidersTable, ProviderRow> {
  $$ProvidersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $TransactionMappingRulesTable,
    List<TransactionMappingRuleRow>
  >
  _transactionMappingRulesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transactionMappingRules,
        aliasName: 'providers__id__transaction_mapping_rules__provider_id',
      );

  $$TransactionMappingRulesTableProcessedTableManager
  get transactionMappingRulesRefs {
    final manager = $$TransactionMappingRulesTableTableManager(
      $_db,
      $_db.transactionMappingRules,
    ).filter((f) => f.providerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transactionMappingRulesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $StagedTransactionsTable,
    List<StagedTransactionRow>
  >
  _stagedTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.stagedTransactions,
        aliasName: 'providers__id__staged_transactions__provider_id',
      );

  $$StagedTransactionsTableProcessedTableManager get stagedTransactionsRefs {
    final manager = $$StagedTransactionsTableTableManager(
      $_db,
      $_db.stagedTransactions,
    ).filter((f) => f.providerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _stagedTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<TransactionRow>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'providers__id__transactions__provider_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.providerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProvidersTableFilterComposer
    extends Composer<_$AppDatabase, $ProvidersTable> {
  $$ProvidersTableFilterComposer({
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

  Expression<bool> transactionMappingRulesRefs(
    Expression<bool> Function($$TransactionMappingRulesTableFilterComposer f) f,
  ) {
    final $$TransactionMappingRulesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.providerId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableFilterComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> stagedTransactionsRefs(
    Expression<bool> Function($$StagedTransactionsTableFilterComposer f) f,
  ) {
    final $$StagedTransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stagedTransactions,
      getReferencedColumn: (t) => t.providerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StagedTransactionsTableFilterComposer(
            $db: $db,
            $table: $db.stagedTransactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.providerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProvidersTableOrderingComposer
    extends Composer<_$AppDatabase, $ProvidersTable> {
  $$ProvidersTableOrderingComposer({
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
}

class $$ProvidersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProvidersTable> {
  $$ProvidersTableAnnotationComposer({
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

  Expression<T> transactionMappingRulesRefs<T extends Object>(
    Expression<T> Function($$TransactionMappingRulesTableAnnotationComposer a)
    f,
  ) {
    final $$TransactionMappingRulesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.providerId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableAnnotationComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> stagedTransactionsRefs<T extends Object>(
    Expression<T> Function($$StagedTransactionsTableAnnotationComposer a) f,
  ) {
    final $$StagedTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.stagedTransactions,
          getReferencedColumn: (t) => t.providerId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StagedTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.stagedTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.providerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProvidersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProvidersTable,
          ProviderRow,
          $$ProvidersTableFilterComposer,
          $$ProvidersTableOrderingComposer,
          $$ProvidersTableAnnotationComposer,
          $$ProvidersTableCreateCompanionBuilder,
          $$ProvidersTableUpdateCompanionBuilder,
          (ProviderRow, $$ProvidersTableReferences),
          ProviderRow,
          PrefetchHooks Function({
            bool transactionMappingRulesRefs,
            bool stagedTransactionsRefs,
            bool transactionsRefs,
          })
        > {
  $$ProvidersTableTableManager(_$AppDatabase db, $ProvidersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProvidersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProvidersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProvidersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
          }) => ProvidersCompanion(id: id, name: name),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
          }) => ProvidersCompanion.insert(id: id, name: name),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProvidersTable, ProviderRow>(table),
                  $$ProvidersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                transactionMappingRulesRefs = false,
                stagedTransactionsRefs = false,
                transactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transactionMappingRulesRefs) db.transactionMappingRules,
                    if (stagedTransactionsRefs) db.stagedTransactions,
                    if (transactionsRefs) db.transactions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transactionMappingRulesRefs)
                        await $_getPrefetchedDataByColumns<
                          ProviderRow,
                          $ProvidersTable,
                          TransactionMappingRuleRow,
                          $TransactionMappingRulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProvidersTableReferences
                              ._transactionMappingRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProvidersTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionMappingRulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'provider_id',
                          typedResults: items,
                        ),
                      if (stagedTransactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProviderRow,
                          $ProvidersTable,
                          StagedTransactionRow,
                          $StagedTransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProvidersTableReferences
                              ._stagedTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProvidersTableReferences(
                                db,
                                table,
                                p0,
                              ).stagedTransactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'provider_id',
                          typedResults: items,
                        ),
                      if (transactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProviderRow,
                          $ProvidersTable,
                          TransactionRow,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProvidersTableReferences
                              ._transactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProvidersTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'provider_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProvidersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProvidersTable,
      ProviderRow,
      $$ProvidersTableFilterComposer,
      $$ProvidersTableOrderingComposer,
      $$ProvidersTableAnnotationComposer,
      $$ProvidersTableCreateCompanionBuilder,
      $$ProvidersTableUpdateCompanionBuilder,
      (ProviderRow, $$ProvidersTableReferences),
      ProviderRow,
      PrefetchHooks Function({
        bool transactionMappingRulesRefs,
        bool stagedTransactionsRefs,
        bool transactionsRefs,
      })
    >;
typedef $$ServicesTableCreateCompanionBuilder = ServicesCompanion Function({
  Value<int> id,
  required String name,
  Value<bool> isCash,
  Value<bool> isInvestment,
  Value<bool> isTax,
  Value<bool> isDiscretionary,
  Value<String?> notes,
  Value<bool> isSystemUnknown,
});
typedef $$ServicesTableUpdateCompanionBuilder = ServicesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<bool> isCash,
  Value<bool> isInvestment,
  Value<bool> isTax,
  Value<bool> isDiscretionary,
  Value<String?> notes,
  Value<bool> isSystemUnknown,
});

final class $$ServicesTableReferences
    extends BaseReferences<_$AppDatabase, $ServicesTable, ServiceRow> {
  $$ServicesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $TransactionMappingRulesTable,
    List<TransactionMappingRuleRow>
  >
  _transactionMappingRulesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transactionMappingRules,
        aliasName: 'services__id__transaction_mapping_rules__service_id',
      );

  $$TransactionMappingRulesTableProcessedTableManager
  get transactionMappingRulesRefs {
    final manager = $$TransactionMappingRulesTableTableManager(
      $_db,
      $_db.transactionMappingRules,
    ).filter((f) => f.serviceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transactionMappingRulesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $TransactionSplitLinesTable,
    List<TransactionSplitLineRow>
  >
  _transactionSplitLinesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transactionSplitLines,
        aliasName: 'services__id__transaction_split_lines__service_id',
      );

  $$TransactionSplitLinesTableProcessedTableManager
  get transactionSplitLinesRefs {
    final manager = $$TransactionSplitLinesTableTableManager(
      $_db,
      $_db.transactionSplitLines,
    ).filter((f) => f.serviceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transactionSplitLinesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $StagedTransactionsTable,
    List<StagedTransactionRow>
  >
  _stagedTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.stagedTransactions,
        aliasName: 'services__id__staged_transactions__service_id',
      );

  $$StagedTransactionsTableProcessedTableManager get stagedTransactionsRefs {
    final manager = $$StagedTransactionsTableTableManager(
      $_db,
      $_db.stagedTransactions,
    ).filter((f) => f.serviceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _stagedTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<TransactionRow>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'services__id__transactions__service_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.serviceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ServicesTableFilterComposer
    extends Composer<_$AppDatabase, $ServicesTable> {
  $$ServicesTableFilterComposer({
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

  ColumnFilters<bool> get isCash => $composableBuilder(
    column: $table.isCash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isInvestment => $composableBuilder(
    column: $table.isInvestment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isTax => $composableBuilder(
    column: $table.isTax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDiscretionary => $composableBuilder(
    column: $table.isDiscretionary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSystemUnknown => $composableBuilder(
    column: $table.isSystemUnknown,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transactionMappingRulesRefs(
    Expression<bool> Function($$TransactionMappingRulesTableFilterComposer f) f,
  ) {
    final $$TransactionMappingRulesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.serviceId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableFilterComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> transactionSplitLinesRefs(
    Expression<bool> Function($$TransactionSplitLinesTableFilterComposer f) f,
  ) {
    final $$TransactionSplitLinesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionSplitLines,
          getReferencedColumn: (t) => t.serviceId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionSplitLinesTableFilterComposer(
                $db: $db,
                $table: $db.transactionSplitLines,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> stagedTransactionsRefs(
    Expression<bool> Function($$StagedTransactionsTableFilterComposer f) f,
  ) {
    final $$StagedTransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stagedTransactions,
      getReferencedColumn: (t) => t.serviceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StagedTransactionsTableFilterComposer(
            $db: $db,
            $table: $db.stagedTransactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.serviceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServicesTableOrderingComposer
    extends Composer<_$AppDatabase, $ServicesTable> {
  $$ServicesTableOrderingComposer({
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

  ColumnOrderings<bool> get isCash => $composableBuilder(
    column: $table.isCash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isInvestment => $composableBuilder(
    column: $table.isInvestment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isTax => $composableBuilder(
    column: $table.isTax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDiscretionary => $composableBuilder(
    column: $table.isDiscretionary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSystemUnknown => $composableBuilder(
    column: $table.isSystemUnknown,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ServicesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServicesTable> {
  $$ServicesTableAnnotationComposer({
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

  GeneratedColumn<bool> get isCash =>
      $composableBuilder(column: $table.isCash, builder: (column) => column);

  GeneratedColumn<bool> get isInvestment => $composableBuilder(
    column: $table.isInvestment,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isTax =>
      $composableBuilder(column: $table.isTax, builder: (column) => column);

  GeneratedColumn<bool> get isDiscretionary => $composableBuilder(
    column: $table.isDiscretionary,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isSystemUnknown => $composableBuilder(
    column: $table.isSystemUnknown,
    builder: (column) => column,
  );

  Expression<T> transactionMappingRulesRefs<T extends Object>(
    Expression<T> Function($$TransactionMappingRulesTableAnnotationComposer a)
    f,
  ) {
    final $$TransactionMappingRulesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.serviceId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableAnnotationComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> transactionSplitLinesRefs<T extends Object>(
    Expression<T> Function($$TransactionSplitLinesTableAnnotationComposer a) f,
  ) {
    final $$TransactionSplitLinesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionSplitLines,
          getReferencedColumn: (t) => t.serviceId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionSplitLinesTableAnnotationComposer(
                $db: $db,
                $table: $db.transactionSplitLines,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> stagedTransactionsRefs<T extends Object>(
    Expression<T> Function($$StagedTransactionsTableAnnotationComposer a) f,
  ) {
    final $$StagedTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.stagedTransactions,
          getReferencedColumn: (t) => t.serviceId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StagedTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.stagedTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.serviceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServicesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServicesTable,
          ServiceRow,
          $$ServicesTableFilterComposer,
          $$ServicesTableOrderingComposer,
          $$ServicesTableAnnotationComposer,
          $$ServicesTableCreateCompanionBuilder,
          $$ServicesTableUpdateCompanionBuilder,
          (ServiceRow, $$ServicesTableReferences),
          ServiceRow,
          PrefetchHooks Function({
            bool transactionMappingRulesRefs,
            bool transactionSplitLinesRefs,
            bool stagedTransactionsRefs,
            bool transactionsRefs,
          })
        > {
  $$ServicesTableTableManager(_$AppDatabase db, $ServicesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServicesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServicesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServicesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isCash = const Value.absent(),
                Value<bool> isInvestment = const Value.absent(),
                Value<bool> isTax = const Value.absent(),
                Value<bool> isDiscretionary = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isSystemUnknown = const Value.absent(),
              }) => ServicesCompanion(
                id: id,
                name: name,
                isCash: isCash,
                isInvestment: isInvestment,
                isTax: isTax,
                isDiscretionary: isDiscretionary,
                notes: notes,
                isSystemUnknown: isSystemUnknown,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<bool> isCash = const Value.absent(),
                Value<bool> isInvestment = const Value.absent(),
                Value<bool> isTax = const Value.absent(),
                Value<bool> isDiscretionary = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isSystemUnknown = const Value.absent(),
              }) => ServicesCompanion.insert(
                id: id,
                name: name,
                isCash: isCash,
                isInvestment: isInvestment,
                isTax: isTax,
                isDiscretionary: isDiscretionary,
                notes: notes,
                isSystemUnknown: isSystemUnknown,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ServicesTable, ServiceRow>(table),
                  $$ServicesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                transactionMappingRulesRefs = false,
                transactionSplitLinesRefs = false,
                stagedTransactionsRefs = false,
                transactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transactionMappingRulesRefs) db.transactionMappingRules,
                    if (transactionSplitLinesRefs) db.transactionSplitLines,
                    if (stagedTransactionsRefs) db.stagedTransactions,
                    if (transactionsRefs) db.transactions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transactionMappingRulesRefs)
                        await $_getPrefetchedDataByColumns<
                          ServiceRow,
                          $ServicesTable,
                          TransactionMappingRuleRow,
                          $TransactionMappingRulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ServicesTableReferences
                              ._transactionMappingRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ServicesTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionMappingRulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'service_id',
                          typedResults: items,
                        ),
                      if (transactionSplitLinesRefs)
                        await $_getPrefetchedDataByColumns<
                          ServiceRow,
                          $ServicesTable,
                          TransactionSplitLineRow,
                          $TransactionSplitLinesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ServicesTableReferences
                              ._transactionSplitLinesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ServicesTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionSplitLinesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'service_id',
                          typedResults: items,
                        ),
                      if (stagedTransactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          ServiceRow,
                          $ServicesTable,
                          StagedTransactionRow,
                          $StagedTransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ServicesTableReferences
                              ._stagedTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ServicesTableReferences(
                                db,
                                table,
                                p0,
                              ).stagedTransactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'service_id',
                          typedResults: items,
                        ),
                      if (transactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          ServiceRow,
                          $ServicesTable,
                          TransactionRow,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ServicesTableReferences
                              ._transactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ServicesTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'service_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ServicesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServicesTable,
      ServiceRow,
      $$ServicesTableFilterComposer,
      $$ServicesTableOrderingComposer,
      $$ServicesTableAnnotationComposer,
      $$ServicesTableCreateCompanionBuilder,
      $$ServicesTableUpdateCompanionBuilder,
      (ServiceRow, $$ServicesTableReferences),
      ServiceRow,
      PrefetchHooks Function({
        bool transactionMappingRulesRefs,
        bool transactionSplitLinesRefs,
        bool stagedTransactionsRefs,
        bool transactionsRefs,
      })
    >;
typedef $$ProcessingPeriodsTableCreateCompanionBuilder =
    ProcessingPeriodsCompanion Function({
      Value<int> id,
      required DateTime startDate,
      required DateTime endDate,
      Value<String> status,
      Value<DateTime> processedAt,
      Value<DateTime?> finalisedAt,
      Value<String?> eomBalancesJson,
    });
typedef $$ProcessingPeriodsTableUpdateCompanionBuilder =
    ProcessingPeriodsCompanion Function({
      Value<int> id,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<String> status,
      Value<DateTime> processedAt,
      Value<DateTime?> finalisedAt,
      Value<String?> eomBalancesJson,
    });

final class $$ProcessingPeriodsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProcessingPeriodsTable,
          ProcessingPeriodRow
        > {
  $$ProcessingPeriodsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $StagedRawTransactionsTable,
    List<StagedRawTransactionRow>
  >
  _stagedRawTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.stagedRawTransactions,
        aliasName: 'processing_periods__id__staged_raw_transactions__period_id',
      );

  $$StagedRawTransactionsTableProcessedTableManager
  get stagedRawTransactionsRefs {
    final manager = $$StagedRawTransactionsTableTableManager(
      $_db,
      $_db.stagedRawTransactions,
    ).filter((f) => f.periodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _stagedRawTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $StagedTransactionsTable,
    List<StagedTransactionRow>
  >
  _stagedTransactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.stagedTransactions,
        aliasName: 'processing_periods__id__staged_transactions__period_id',
      );

  $$StagedTransactionsTableProcessedTableManager get stagedTransactionsRefs {
    final manager = $$StagedTransactionsTableTableManager(
      $_db,
      $_db.stagedTransactions,
    ).filter((f) => f.periodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _stagedTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<TransactionRow>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'processing_periods__id__transactions__period_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.periodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProcessingPeriodsTableFilterComposer
    extends Composer<_$AppDatabase, $ProcessingPeriodsTable> {
  $$ProcessingPeriodsTableFilterComposer({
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

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get finalisedAt => $composableBuilder(
    column: $table.finalisedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eomBalancesJson => $composableBuilder(
    column: $table.eomBalancesJson,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> stagedRawTransactionsRefs(
    Expression<bool> Function($$StagedRawTransactionsTableFilterComposer f) f,
  ) {
    final $$StagedRawTransactionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.stagedRawTransactions,
          getReferencedColumn: (t) => t.periodId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StagedRawTransactionsTableFilterComposer(
                $db: $db,
                $table: $db.stagedRawTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> stagedTransactionsRefs(
    Expression<bool> Function($$StagedTransactionsTableFilterComposer f) f,
  ) {
    final $$StagedTransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stagedTransactions,
      getReferencedColumn: (t) => t.periodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StagedTransactionsTableFilterComposer(
            $db: $db,
            $table: $db.stagedTransactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.periodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProcessingPeriodsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProcessingPeriodsTable> {
  $$ProcessingPeriodsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get finalisedAt => $composableBuilder(
    column: $table.finalisedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eomBalancesJson => $composableBuilder(
    column: $table.eomBalancesJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProcessingPeriodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProcessingPeriodsTable> {
  $$ProcessingPeriodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get finalisedAt => $composableBuilder(
    column: $table.finalisedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get eomBalancesJson => $composableBuilder(
    column: $table.eomBalancesJson,
    builder: (column) => column,
  );

  Expression<T> stagedRawTransactionsRefs<T extends Object>(
    Expression<T> Function($$StagedRawTransactionsTableAnnotationComposer a) f,
  ) {
    final $$StagedRawTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.stagedRawTransactions,
          getReferencedColumn: (t) => t.periodId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StagedRawTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.stagedRawTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> stagedTransactionsRefs<T extends Object>(
    Expression<T> Function($$StagedTransactionsTableAnnotationComposer a) f,
  ) {
    final $$StagedTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.stagedTransactions,
          getReferencedColumn: (t) => t.periodId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StagedTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.stagedTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.periodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProcessingPeriodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProcessingPeriodsTable,
          ProcessingPeriodRow,
          $$ProcessingPeriodsTableFilterComposer,
          $$ProcessingPeriodsTableOrderingComposer,
          $$ProcessingPeriodsTableAnnotationComposer,
          $$ProcessingPeriodsTableCreateCompanionBuilder,
          $$ProcessingPeriodsTableUpdateCompanionBuilder,
          (ProcessingPeriodRow, $$ProcessingPeriodsTableReferences),
          ProcessingPeriodRow,
          PrefetchHooks Function({
            bool stagedRawTransactionsRefs,
            bool stagedTransactionsRefs,
            bool transactionsRefs,
          })
        > {
  $$ProcessingPeriodsTableTableManager(
    _$AppDatabase db,
    $ProcessingPeriodsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProcessingPeriodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProcessingPeriodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProcessingPeriodsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> processedAt = const Value.absent(),
                Value<DateTime?> finalisedAt = const Value.absent(),
                Value<String?> eomBalancesJson = const Value.absent(),
              }) => ProcessingPeriodsCompanion(
                id: id,
                startDate: startDate,
                endDate: endDate,
                status: status,
                processedAt: processedAt,
                finalisedAt: finalisedAt,
                eomBalancesJson: eomBalancesJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime startDate,
                required DateTime endDate,
                Value<String> status = const Value.absent(),
                Value<DateTime> processedAt = const Value.absent(),
                Value<DateTime?> finalisedAt = const Value.absent(),
                Value<String?> eomBalancesJson = const Value.absent(),
              }) => ProcessingPeriodsCompanion.insert(
                id: id,
                startDate: startDate,
                endDate: endDate,
                status: status,
                processedAt: processedAt,
                finalisedAt: finalisedAt,
                eomBalancesJson: eomBalancesJson,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProcessingPeriodsTable, ProcessingPeriodRow>(
                    table,
                  ),
                  $$ProcessingPeriodsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                stagedRawTransactionsRefs = false,
                stagedTransactionsRefs = false,
                transactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (stagedRawTransactionsRefs) db.stagedRawTransactions,
                    if (stagedTransactionsRefs) db.stagedTransactions,
                    if (transactionsRefs) db.transactions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (stagedRawTransactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProcessingPeriodRow,
                          $ProcessingPeriodsTable,
                          StagedRawTransactionRow,
                          $StagedRawTransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProcessingPeriodsTableReferences
                              ._stagedRawTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProcessingPeriodsTableReferences(
                                db,
                                table,
                                p0,
                              ).stagedRawTransactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'period_id',
                          typedResults: items,
                        ),
                      if (stagedTransactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProcessingPeriodRow,
                          $ProcessingPeriodsTable,
                          StagedTransactionRow,
                          $StagedTransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProcessingPeriodsTableReferences
                              ._stagedTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProcessingPeriodsTableReferences(
                                db,
                                table,
                                p0,
                              ).stagedTransactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'period_id',
                          typedResults: items,
                        ),
                      if (transactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProcessingPeriodRow,
                          $ProcessingPeriodsTable,
                          TransactionRow,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProcessingPeriodsTableReferences
                              ._transactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProcessingPeriodsTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'period_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProcessingPeriodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProcessingPeriodsTable,
      ProcessingPeriodRow,
      $$ProcessingPeriodsTableFilterComposer,
      $$ProcessingPeriodsTableOrderingComposer,
      $$ProcessingPeriodsTableAnnotationComposer,
      $$ProcessingPeriodsTableCreateCompanionBuilder,
      $$ProcessingPeriodsTableUpdateCompanionBuilder,
      (ProcessingPeriodRow, $$ProcessingPeriodsTableReferences),
      ProcessingPeriodRow,
      PrefetchHooks Function({
        bool stagedRawTransactionsRefs,
        bool stagedTransactionsRefs,
        bool transactionsRefs,
      })
    >;
typedef $$DropTransactionRulesTableCreateCompanionBuilder =
    DropTransactionRulesCompanion Function({
      Value<int> id,
      required String transactionTypePattern,
      Value<String> categoryPattern,
      Value<String> matchMode,
      Value<bool> isActive,
      Value<String?> notes,
    });
typedef $$DropTransactionRulesTableUpdateCompanionBuilder =
    DropTransactionRulesCompanion Function({
      Value<int> id,
      Value<String> transactionTypePattern,
      Value<String> categoryPattern,
      Value<String> matchMode,
      Value<bool> isActive,
      Value<String?> notes,
    });

class $$DropTransactionRulesTableFilterComposer
    extends Composer<_$AppDatabase, $DropTransactionRulesTable> {
  $$DropTransactionRulesTableFilterComposer({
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

  ColumnFilters<String> get transactionTypePattern => $composableBuilder(
    column: $table.transactionTypePattern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoryPattern => $composableBuilder(
    column: $table.categoryPattern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get matchMode => $composableBuilder(
    column: $table.matchMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DropTransactionRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $DropTransactionRulesTable> {
  $$DropTransactionRulesTableOrderingComposer({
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

  ColumnOrderings<String> get transactionTypePattern => $composableBuilder(
    column: $table.transactionTypePattern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoryPattern => $composableBuilder(
    column: $table.categoryPattern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get matchMode => $composableBuilder(
    column: $table.matchMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DropTransactionRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DropTransactionRulesTable> {
  $$DropTransactionRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get transactionTypePattern => $composableBuilder(
    column: $table.transactionTypePattern,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoryPattern => $composableBuilder(
    column: $table.categoryPattern,
    builder: (column) => column,
  );

  GeneratedColumn<String> get matchMode =>
      $composableBuilder(column: $table.matchMode, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$DropTransactionRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DropTransactionRulesTable,
          DropTransactionRuleRow,
          $$DropTransactionRulesTableFilterComposer,
          $$DropTransactionRulesTableOrderingComposer,
          $$DropTransactionRulesTableAnnotationComposer,
          $$DropTransactionRulesTableCreateCompanionBuilder,
          $$DropTransactionRulesTableUpdateCompanionBuilder,
          (
            DropTransactionRuleRow,
            BaseReferences<
              _$AppDatabase,
              $DropTransactionRulesTable,
              DropTransactionRuleRow
            >,
          ),
          DropTransactionRuleRow,
          PrefetchHooks Function()
        > {
  $$DropTransactionRulesTableTableManager(
    _$AppDatabase db,
    $DropTransactionRulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DropTransactionRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DropTransactionRulesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DropTransactionRulesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> transactionTypePattern = const Value.absent(),
                Value<String> categoryPattern = const Value.absent(),
                Value<String> matchMode = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => DropTransactionRulesCompanion(
                id: id,
                transactionTypePattern: transactionTypePattern,
                categoryPattern: categoryPattern,
                matchMode: matchMode,
                isActive: isActive,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String transactionTypePattern,
                Value<String> categoryPattern = const Value.absent(),
                Value<String> matchMode = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => DropTransactionRulesCompanion.insert(
                id: id,
                transactionTypePattern: transactionTypePattern,
                categoryPattern: categoryPattern,
                matchMode: matchMode,
                isActive: isActive,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $DropTransactionRulesTable,
                    DropTransactionRuleRow
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DropTransactionRulesTable,
                    DropTransactionRuleRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DropTransactionRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DropTransactionRulesTable,
      DropTransactionRuleRow,
      $$DropTransactionRulesTableFilterComposer,
      $$DropTransactionRulesTableOrderingComposer,
      $$DropTransactionRulesTableAnnotationComposer,
      $$DropTransactionRulesTableCreateCompanionBuilder,
      $$DropTransactionRulesTableUpdateCompanionBuilder,
      (
        DropTransactionRuleRow,
        BaseReferences<
          _$AppDatabase,
          $DropTransactionRulesTable,
          DropTransactionRuleRow
        >,
      ),
      DropTransactionRuleRow,
      PrefetchHooks Function()
    >;
typedef $$TransactionMappingRulesTableCreateCompanionBuilder =
    TransactionMappingRulesCompanion Function({
      Value<int> id,
      Value<int?> legacyMapId,
      Value<int> priority,
      Value<int?> accountId,
      Value<String?> accountNumberPattern,
      Value<String?> transactionDetailsPattern,
      Value<String?> merchantNamePattern,
      Value<bool> manualReviewFlag,
      required int supplierId,
      Value<int?> providerId,
      required int serviceId,
      Value<String?> defaultDescription,
      Value<bool> splitFlag,
      Value<bool> isActive,
    });
typedef $$TransactionMappingRulesTableUpdateCompanionBuilder =
    TransactionMappingRulesCompanion Function({
      Value<int> id,
      Value<int?> legacyMapId,
      Value<int> priority,
      Value<int?> accountId,
      Value<String?> accountNumberPattern,
      Value<String?> transactionDetailsPattern,
      Value<String?> merchantNamePattern,
      Value<bool> manualReviewFlag,
      Value<int> supplierId,
      Value<int?> providerId,
      Value<int> serviceId,
      Value<String?> defaultDescription,
      Value<bool> splitFlag,
      Value<bool> isActive,
    });

final class $$TransactionMappingRulesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TransactionMappingRulesTable,
          TransactionMappingRuleRow
        > {
  $$TransactionMappingRulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AccountsTable _accountIdTable(_$AppDatabase db) => db.accounts
      .createAlias('transaction_mapping_rules__account_id__accounts__id');

  $$AccountsTableProcessedTableManager? get accountId {
    final $_column = $_itemColumn<int>('account_id');
    if ($_column == null) return null;
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SuppliersTable _supplierIdTable(_$AppDatabase db) => db.suppliers
      .createAlias('transaction_mapping_rules__supplier_id__suppliers__id');

  $$SuppliersTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<int>('supplier_id')!;

    final manager = $$SuppliersTableTableManager(
      $_db,
      $_db.suppliers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProvidersTable _providerIdTable(_$AppDatabase db) => db.providers
      .createAlias('transaction_mapping_rules__provider_id__providers__id');

  $$ProvidersTableProcessedTableManager? get providerId {
    final $_column = $_itemColumn<int>('provider_id');
    if ($_column == null) return null;
    final manager = $$ProvidersTableTableManager(
      $_db,
      $_db.providers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_providerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ServicesTable _serviceIdTable(_$AppDatabase db) => db.services
      .createAlias('transaction_mapping_rules__service_id__services__id');

  $$ServicesTableProcessedTableManager get serviceId {
    final $_column = $_itemColumn<int>('service_id')!;

    final manager = $$ServicesTableTableManager(
      $_db,
      $_db.services,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_serviceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $TransactionSplitRulesTable,
    List<TransactionSplitRuleRow>
  >
  _transactionSplitRulesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transactionSplitRules,
        aliasName: 'transaction_mapping_rules__id__transaction_split_rules__mapping_rule_id',
      );

  $$TransactionSplitRulesTableProcessedTableManager
  get transactionSplitRulesRefs {
    final manager = $$TransactionSplitRulesTableTableManager(
      $_db,
      $_db.transactionSplitRules,
    ).filter((f) => f.mappingRuleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transactionSplitRulesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $StagedTransactionsTable,
    List<StagedTransactionRow>
  >
  _stagedTransactionsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.stagedTransactions,
    aliasName:
        'transaction_mapping_rules__id__staged_transactions__mapping_rule_id',
  );

  $$StagedTransactionsTableProcessedTableManager get stagedTransactionsRefs {
    final manager = $$StagedTransactionsTableTableManager(
      $_db,
      $_db.stagedTransactions,
    ).filter((f) => f.mappingRuleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _stagedTransactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TransactionMappingRulesTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionMappingRulesTable> {
  $$TransactionMappingRulesTableFilterComposer({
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

  ColumnFilters<int> get legacyMapId => $composableBuilder(
    column: $table.legacyMapId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountNumberPattern => $composableBuilder(
    column: $table.accountNumberPattern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionDetailsPattern => $composableBuilder(
    column: $table.transactionDetailsPattern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get merchantNamePattern => $composableBuilder(
    column: $table.merchantNamePattern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get manualReviewFlag => $composableBuilder(
    column: $table.manualReviewFlag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultDescription => $composableBuilder(
    column: $table.defaultDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get splitFlag => $composableBuilder(
    column: $table.splitFlag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableFilterComposer get supplierId {
    final $$SuppliersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableFilterComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProvidersTableFilterComposer get providerId {
    final $$ProvidersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableFilterComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServicesTableFilterComposer get serviceId {
    final $$ServicesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.services,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicesTableFilterComposer(
            $db: $db,
            $table: $db.services,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> transactionSplitRulesRefs(
    Expression<bool> Function($$TransactionSplitRulesTableFilterComposer f) f,
  ) {
    final $$TransactionSplitRulesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionSplitRules,
          getReferencedColumn: (t) => t.mappingRuleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionSplitRulesTableFilterComposer(
                $db: $db,
                $table: $db.transactionSplitRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> stagedTransactionsRefs(
    Expression<bool> Function($$StagedTransactionsTableFilterComposer f) f,
  ) {
    final $$StagedTransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stagedTransactions,
      getReferencedColumn: (t) => t.mappingRuleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StagedTransactionsTableFilterComposer(
            $db: $db,
            $table: $db.stagedTransactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TransactionMappingRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionMappingRulesTable> {
  $$TransactionMappingRulesTableOrderingComposer({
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

  ColumnOrderings<int> get legacyMapId => $composableBuilder(
    column: $table.legacyMapId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountNumberPattern => $composableBuilder(
    column: $table.accountNumberPattern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionDetailsPattern => $composableBuilder(
    column: $table.transactionDetailsPattern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get merchantNamePattern => $composableBuilder(
    column: $table.merchantNamePattern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get manualReviewFlag => $composableBuilder(
    column: $table.manualReviewFlag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultDescription => $composableBuilder(
    column: $table.defaultDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get splitFlag => $composableBuilder(
    column: $table.splitFlag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableOrderingComposer get supplierId {
    final $$SuppliersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableOrderingComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProvidersTableOrderingComposer get providerId {
    final $$ProvidersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableOrderingComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServicesTableOrderingComposer get serviceId {
    final $$ServicesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.services,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicesTableOrderingComposer(
            $db: $db,
            $table: $db.services,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionMappingRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionMappingRulesTable> {
  $$TransactionMappingRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get legacyMapId => $composableBuilder(
    column: $table.legacyMapId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get accountNumberPattern => $composableBuilder(
    column: $table.accountNumberPattern,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transactionDetailsPattern => $composableBuilder(
    column: $table.transactionDetailsPattern,
    builder: (column) => column,
  );

  GeneratedColumn<String> get merchantNamePattern => $composableBuilder(
    column: $table.merchantNamePattern,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get manualReviewFlag => $composableBuilder(
    column: $table.manualReviewFlag,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultDescription => $composableBuilder(
    column: $table.defaultDescription,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get splitFlag =>
      $composableBuilder(column: $table.splitFlag, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableAnnotationComposer get supplierId {
    final $$SuppliersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProvidersTableAnnotationComposer get providerId {
    final $$ProvidersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableAnnotationComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServicesTableAnnotationComposer get serviceId {
    final $$ServicesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.services,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicesTableAnnotationComposer(
            $db: $db,
            $table: $db.services,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> transactionSplitRulesRefs<T extends Object>(
    Expression<T> Function($$TransactionSplitRulesTableAnnotationComposer a) f,
  ) {
    final $$TransactionSplitRulesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionSplitRules,
          getReferencedColumn: (t) => t.mappingRuleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionSplitRulesTableAnnotationComposer(
                $db: $db,
                $table: $db.transactionSplitRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> stagedTransactionsRefs<T extends Object>(
    Expression<T> Function($$StagedTransactionsTableAnnotationComposer a) f,
  ) {
    final $$StagedTransactionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.stagedTransactions,
          getReferencedColumn: (t) => t.mappingRuleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StagedTransactionsTableAnnotationComposer(
                $db: $db,
                $table: $db.stagedTransactions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TransactionMappingRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionMappingRulesTable,
          TransactionMappingRuleRow,
          $$TransactionMappingRulesTableFilterComposer,
          $$TransactionMappingRulesTableOrderingComposer,
          $$TransactionMappingRulesTableAnnotationComposer,
          $$TransactionMappingRulesTableCreateCompanionBuilder,
          $$TransactionMappingRulesTableUpdateCompanionBuilder,
          (TransactionMappingRuleRow, $$TransactionMappingRulesTableReferences),
          TransactionMappingRuleRow,
          PrefetchHooks Function({
            bool accountId,
            bool supplierId,
            bool providerId,
            bool serviceId,
            bool transactionSplitRulesRefs,
            bool stagedTransactionsRefs,
          })
        > {
  $$TransactionMappingRulesTableTableManager(
    _$AppDatabase db,
    $TransactionMappingRulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionMappingRulesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TransactionMappingRulesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TransactionMappingRulesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> legacyMapId = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<int?> accountId = const Value.absent(),
                Value<String?> accountNumberPattern = const Value.absent(),
                Value<String?> transactionDetailsPattern = const Value.absent(),
                Value<String?> merchantNamePattern = const Value.absent(),
                Value<bool> manualReviewFlag = const Value.absent(),
                Value<int> supplierId = const Value.absent(),
                Value<int?> providerId = const Value.absent(),
                Value<int> serviceId = const Value.absent(),
                Value<String?> defaultDescription = const Value.absent(),
                Value<bool> splitFlag = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => TransactionMappingRulesCompanion(
                id: id,
                legacyMapId: legacyMapId,
                priority: priority,
                accountId: accountId,
                accountNumberPattern: accountNumberPattern,
                transactionDetailsPattern: transactionDetailsPattern,
                merchantNamePattern: merchantNamePattern,
                manualReviewFlag: manualReviewFlag,
                supplierId: supplierId,
                providerId: providerId,
                serviceId: serviceId,
                defaultDescription: defaultDescription,
                splitFlag: splitFlag,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> legacyMapId = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<int?> accountId = const Value.absent(),
                Value<String?> accountNumberPattern = const Value.absent(),
                Value<String?> transactionDetailsPattern = const Value.absent(),
                Value<String?> merchantNamePattern = const Value.absent(),
                Value<bool> manualReviewFlag = const Value.absent(),
                required int supplierId,
                Value<int?> providerId = const Value.absent(),
                required int serviceId,
                Value<String?> defaultDescription = const Value.absent(),
                Value<bool> splitFlag = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => TransactionMappingRulesCompanion.insert(
                id: id,
                legacyMapId: legacyMapId,
                priority: priority,
                accountId: accountId,
                accountNumberPattern: accountNumberPattern,
                transactionDetailsPattern: transactionDetailsPattern,
                merchantNamePattern: merchantNamePattern,
                manualReviewFlag: manualReviewFlag,
                supplierId: supplierId,
                providerId: providerId,
                serviceId: serviceId,
                defaultDescription: defaultDescription,
                splitFlag: splitFlag,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TransactionMappingRulesTable,
                    TransactionMappingRuleRow
                  >(table),
                  $$TransactionMappingRulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                accountId = false,
                supplierId = false,
                providerId = false,
                serviceId = false,
                transactionSplitRulesRefs = false,
                stagedTransactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transactionSplitRulesRefs) db.transactionSplitRules,
                    if (stagedTransactionsRefs) db.stagedTransactions,
                  ],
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
                        if (accountId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.accountId,
                            referencedTable:
                                $$TransactionMappingRulesTableReferences
                                    ._accountIdTable(db),
                            referencedColumn:
                                $$TransactionMappingRulesTableReferences
                                    ._accountIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (supplierId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierId,
                            referencedTable:
                                $$TransactionMappingRulesTableReferences
                                    ._supplierIdTable(db),
                            referencedColumn:
                                $$TransactionMappingRulesTableReferences
                                    ._supplierIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (providerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.providerId,
                            referencedTable:
                                $$TransactionMappingRulesTableReferences
                                    ._providerIdTable(db),
                            referencedColumn:
                                $$TransactionMappingRulesTableReferences
                                    ._providerIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (serviceId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.serviceId,
                            referencedTable:
                                $$TransactionMappingRulesTableReferences
                                    ._serviceIdTable(db),
                            referencedColumn:
                                $$TransactionMappingRulesTableReferences
                                    ._serviceIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transactionSplitRulesRefs)
                        await $_getPrefetchedDataByColumns<
                          TransactionMappingRuleRow,
                          $TransactionMappingRulesTable,
                          TransactionSplitRuleRow,
                          $TransactionSplitRulesTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$TransactionMappingRulesTableReferences
                                  ._transactionSplitRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TransactionMappingRulesTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionSplitRulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mapping_rule_id',
                          typedResults: items,
                        ),
                      if (stagedTransactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          TransactionMappingRuleRow,
                          $TransactionMappingRulesTable,
                          StagedTransactionRow,
                          $StagedTransactionsTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$TransactionMappingRulesTableReferences
                                  ._stagedTransactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TransactionMappingRulesTableReferences(
                                db,
                                table,
                                p0,
                              ).stagedTransactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mapping_rule_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TransactionMappingRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionMappingRulesTable,
      TransactionMappingRuleRow,
      $$TransactionMappingRulesTableFilterComposer,
      $$TransactionMappingRulesTableOrderingComposer,
      $$TransactionMappingRulesTableAnnotationComposer,
      $$TransactionMappingRulesTableCreateCompanionBuilder,
      $$TransactionMappingRulesTableUpdateCompanionBuilder,
      (TransactionMappingRuleRow, $$TransactionMappingRulesTableReferences),
      TransactionMappingRuleRow,
      PrefetchHooks Function({
        bool accountId,
        bool supplierId,
        bool providerId,
        bool serviceId,
        bool transactionSplitRulesRefs,
        bool stagedTransactionsRefs,
      })
    >;
typedef $$TransactionSplitRulesTableCreateCompanionBuilder =
    TransactionSplitRulesCompanion Function({
      Value<int> id,
      required int mappingRuleId,
      required double matchAmount,
      Value<double> tolerance,
      Value<bool> isActive,
    });
typedef $$TransactionSplitRulesTableUpdateCompanionBuilder =
    TransactionSplitRulesCompanion Function({
      Value<int> id,
      Value<int> mappingRuleId,
      Value<double> matchAmount,
      Value<double> tolerance,
      Value<bool> isActive,
    });

final class $$TransactionSplitRulesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TransactionSplitRulesTable,
          TransactionSplitRuleRow
        > {
  $$TransactionSplitRulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TransactionMappingRulesTable _mappingRuleIdTable(
    _$AppDatabase db,
  ) => db.transactionMappingRules.createAlias(
    'transaction_split_rules__mapping_rule_id__transaction_mapping_rules__id',
  );

  $$TransactionMappingRulesTableProcessedTableManager get mappingRuleId {
    final $_column = $_itemColumn<int>('mapping_rule_id')!;

    final manager = $$TransactionMappingRulesTableTableManager(
      $_db,
      $_db.transactionMappingRules,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mappingRuleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $TransactionSplitLinesTable,
    List<TransactionSplitLineRow>
  >
  _transactionSplitLinesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.transactionSplitLines,
    aliasName:
        'transaction_split_rules__id__transaction_split_lines__split_rule_id',
  );

  $$TransactionSplitLinesTableProcessedTableManager
  get transactionSplitLinesRefs {
    final manager = $$TransactionSplitLinesTableTableManager(
      $_db,
      $_db.transactionSplitLines,
    ).filter((f) => f.splitRuleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transactionSplitLinesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TransactionSplitRulesTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionSplitRulesTable> {
  $$TransactionSplitRulesTableFilterComposer({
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

  ColumnFilters<double> get matchAmount => $composableBuilder(
    column: $table.matchAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tolerance => $composableBuilder(
    column: $table.tolerance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  $$TransactionMappingRulesTableFilterComposer get mappingRuleId {
    final $$TransactionMappingRulesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.mappingRuleId,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableFilterComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<bool> transactionSplitLinesRefs(
    Expression<bool> Function($$TransactionSplitLinesTableFilterComposer f) f,
  ) {
    final $$TransactionSplitLinesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionSplitLines,
          getReferencedColumn: (t) => t.splitRuleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionSplitLinesTableFilterComposer(
                $db: $db,
                $table: $db.transactionSplitLines,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TransactionSplitRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionSplitRulesTable> {
  $$TransactionSplitRulesTableOrderingComposer({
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

  ColumnOrderings<double> get matchAmount => $composableBuilder(
    column: $table.matchAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tolerance => $composableBuilder(
    column: $table.tolerance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  $$TransactionMappingRulesTableOrderingComposer get mappingRuleId {
    final $$TransactionMappingRulesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.mappingRuleId,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableOrderingComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TransactionSplitRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionSplitRulesTable> {
  $$TransactionSplitRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get matchAmount => $composableBuilder(
    column: $table.matchAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get tolerance =>
      $composableBuilder(column: $table.tolerance, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  $$TransactionMappingRulesTableAnnotationComposer get mappingRuleId {
    final $$TransactionMappingRulesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.mappingRuleId,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableAnnotationComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> transactionSplitLinesRefs<T extends Object>(
    Expression<T> Function($$TransactionSplitLinesTableAnnotationComposer a) f,
  ) {
    final $$TransactionSplitLinesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionSplitLines,
          getReferencedColumn: (t) => t.splitRuleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionSplitLinesTableAnnotationComposer(
                $db: $db,
                $table: $db.transactionSplitLines,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TransactionSplitRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionSplitRulesTable,
          TransactionSplitRuleRow,
          $$TransactionSplitRulesTableFilterComposer,
          $$TransactionSplitRulesTableOrderingComposer,
          $$TransactionSplitRulesTableAnnotationComposer,
          $$TransactionSplitRulesTableCreateCompanionBuilder,
          $$TransactionSplitRulesTableUpdateCompanionBuilder,
          (TransactionSplitRuleRow, $$TransactionSplitRulesTableReferences),
          TransactionSplitRuleRow,
          PrefetchHooks Function({
            bool mappingRuleId,
            bool transactionSplitLinesRefs,
          })
        > {
  $$TransactionSplitRulesTableTableManager(
    _$AppDatabase db,
    $TransactionSplitRulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionSplitRulesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TransactionSplitRulesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TransactionSplitRulesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> mappingRuleId = const Value.absent(),
                Value<double> matchAmount = const Value.absent(),
                Value<double> tolerance = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => TransactionSplitRulesCompanion(
                id: id,
                mappingRuleId: mappingRuleId,
                matchAmount: matchAmount,
                tolerance: tolerance,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int mappingRuleId,
                required double matchAmount,
                Value<double> tolerance = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => TransactionSplitRulesCompanion.insert(
                id: id,
                mappingRuleId: mappingRuleId,
                matchAmount: matchAmount,
                tolerance: tolerance,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TransactionSplitRulesTable,
                    TransactionSplitRuleRow
                  >(table),
                  $$TransactionSplitRulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({mappingRuleId = false, transactionSplitLinesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transactionSplitLinesRefs) db.transactionSplitLines,
                  ],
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
                        if (mappingRuleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.mappingRuleId,
                            referencedTable:
                                $$TransactionSplitRulesTableReferences
                                    ._mappingRuleIdTable(db),
                            referencedColumn:
                                $$TransactionSplitRulesTableReferences
                                    ._mappingRuleIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transactionSplitLinesRefs)
                        await $_getPrefetchedDataByColumns<
                          TransactionSplitRuleRow,
                          $TransactionSplitRulesTable,
                          TransactionSplitLineRow,
                          $TransactionSplitLinesTable
                        >(
                          currentTable: table,
                          referencedTable:
                              $$TransactionSplitRulesTableReferences
                                  ._transactionSplitLinesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TransactionSplitRulesTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionSplitLinesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'split_rule_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TransactionSplitRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionSplitRulesTable,
      TransactionSplitRuleRow,
      $$TransactionSplitRulesTableFilterComposer,
      $$TransactionSplitRulesTableOrderingComposer,
      $$TransactionSplitRulesTableAnnotationComposer,
      $$TransactionSplitRulesTableCreateCompanionBuilder,
      $$TransactionSplitRulesTableUpdateCompanionBuilder,
      (TransactionSplitRuleRow, $$TransactionSplitRulesTableReferences),
      TransactionSplitRuleRow,
      PrefetchHooks Function({
        bool mappingRuleId,
        bool transactionSplitLinesRefs,
      })
    >;
typedef $$TransactionSplitLinesTableCreateCompanionBuilder =
    TransactionSplitLinesCompanion Function({
      Value<int> id,
      required int splitRuleId,
      Value<int> lineOrder,
      Value<int?> serviceId,
      Value<int?> supplierIdOverride,
      Value<String?> descriptionOverride,
      Value<bool?> manualReviewOverride,
      Value<double?> splitAmount,
    });
typedef $$TransactionSplitLinesTableUpdateCompanionBuilder =
    TransactionSplitLinesCompanion Function({
      Value<int> id,
      Value<int> splitRuleId,
      Value<int> lineOrder,
      Value<int?> serviceId,
      Value<int?> supplierIdOverride,
      Value<String?> descriptionOverride,
      Value<bool?> manualReviewOverride,
      Value<double?> splitAmount,
    });

final class $$TransactionSplitLinesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TransactionSplitLinesTable,
          TransactionSplitLineRow
        > {
  $$TransactionSplitLinesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TransactionSplitRulesTable _splitRuleIdTable(_$AppDatabase db) =>
      db.transactionSplitRules.createAlias(
        'transaction_split_lines__split_rule_id__transaction_split_rules__id',
      );

  $$TransactionSplitRulesTableProcessedTableManager get splitRuleId {
    final $_column = $_itemColumn<int>('split_rule_id')!;

    final manager = $$TransactionSplitRulesTableTableManager(
      $_db,
      $_db.transactionSplitRules,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_splitRuleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ServicesTable _serviceIdTable(_$AppDatabase db) => db.services
      .createAlias('transaction_split_lines__service_id__services__id');

  $$ServicesTableProcessedTableManager? get serviceId {
    final $_column = $_itemColumn<int>('service_id');
    if ($_column == null) return null;
    final manager = $$ServicesTableTableManager(
      $_db,
      $_db.services,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_serviceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SuppliersTable _supplierIdOverrideTable(_$AppDatabase db) =>
      db.suppliers.createAlias(
        'transaction_split_lines__supplier_id_override__suppliers__id',
      );

  $$SuppliersTableProcessedTableManager? get supplierIdOverride {
    final $_column = $_itemColumn<int>('supplier_id_override');
    if ($_column == null) return null;
    final manager = $$SuppliersTableTableManager(
      $_db,
      $_db.suppliers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdOverrideTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TransactionSplitLinesTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionSplitLinesTable> {
  $$TransactionSplitLinesTableFilterComposer({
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

  ColumnFilters<int> get lineOrder => $composableBuilder(
    column: $table.lineOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionOverride => $composableBuilder(
    column: $table.descriptionOverride,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get manualReviewOverride => $composableBuilder(
    column: $table.manualReviewOverride,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get splitAmount => $composableBuilder(
    column: $table.splitAmount,
    builder: (column) => ColumnFilters(column),
  );

  $$TransactionSplitRulesTableFilterComposer get splitRuleId {
    final $$TransactionSplitRulesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.splitRuleId,
          referencedTable: $db.transactionSplitRules,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionSplitRulesTableFilterComposer(
                $db: $db,
                $table: $db.transactionSplitRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$ServicesTableFilterComposer get serviceId {
    final $$ServicesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.services,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicesTableFilterComposer(
            $db: $db,
            $table: $db.services,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableFilterComposer get supplierIdOverride {
    final $$SuppliersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierIdOverride,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableFilterComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionSplitLinesTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionSplitLinesTable> {
  $$TransactionSplitLinesTableOrderingComposer({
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

  ColumnOrderings<int> get lineOrder => $composableBuilder(
    column: $table.lineOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionOverride => $composableBuilder(
    column: $table.descriptionOverride,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get manualReviewOverride => $composableBuilder(
    column: $table.manualReviewOverride,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get splitAmount => $composableBuilder(
    column: $table.splitAmount,
    builder: (column) => ColumnOrderings(column),
  );

  $$TransactionSplitRulesTableOrderingComposer get splitRuleId {
    final $$TransactionSplitRulesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.splitRuleId,
          referencedTable: $db.transactionSplitRules,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionSplitRulesTableOrderingComposer(
                $db: $db,
                $table: $db.transactionSplitRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$ServicesTableOrderingComposer get serviceId {
    final $$ServicesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.services,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicesTableOrderingComposer(
            $db: $db,
            $table: $db.services,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableOrderingComposer get supplierIdOverride {
    final $$SuppliersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierIdOverride,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableOrderingComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionSplitLinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionSplitLinesTable> {
  $$TransactionSplitLinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get lineOrder =>
      $composableBuilder(column: $table.lineOrder, builder: (column) => column);

  GeneratedColumn<String> get descriptionOverride => $composableBuilder(
    column: $table.descriptionOverride,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get manualReviewOverride => $composableBuilder(
    column: $table.manualReviewOverride,
    builder: (column) => column,
  );

  GeneratedColumn<double> get splitAmount => $composableBuilder(
    column: $table.splitAmount,
    builder: (column) => column,
  );

  $$TransactionSplitRulesTableAnnotationComposer get splitRuleId {
    final $$TransactionSplitRulesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.splitRuleId,
          referencedTable: $db.transactionSplitRules,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionSplitRulesTableAnnotationComposer(
                $db: $db,
                $table: $db.transactionSplitRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$ServicesTableAnnotationComposer get serviceId {
    final $$ServicesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.services,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicesTableAnnotationComposer(
            $db: $db,
            $table: $db.services,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableAnnotationComposer get supplierIdOverride {
    final $$SuppliersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierIdOverride,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionSplitLinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionSplitLinesTable,
          TransactionSplitLineRow,
          $$TransactionSplitLinesTableFilterComposer,
          $$TransactionSplitLinesTableOrderingComposer,
          $$TransactionSplitLinesTableAnnotationComposer,
          $$TransactionSplitLinesTableCreateCompanionBuilder,
          $$TransactionSplitLinesTableUpdateCompanionBuilder,
          (TransactionSplitLineRow, $$TransactionSplitLinesTableReferences),
          TransactionSplitLineRow,
          PrefetchHooks Function({
            bool splitRuleId,
            bool serviceId,
            bool supplierIdOverride,
          })
        > {
  $$TransactionSplitLinesTableTableManager(
    _$AppDatabase db,
    $TransactionSplitLinesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionSplitLinesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TransactionSplitLinesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TransactionSplitLinesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> splitRuleId = const Value.absent(),
                Value<int> lineOrder = const Value.absent(),
                Value<int?> serviceId = const Value.absent(),
                Value<int?> supplierIdOverride = const Value.absent(),
                Value<String?> descriptionOverride = const Value.absent(),
                Value<bool?> manualReviewOverride = const Value.absent(),
                Value<double?> splitAmount = const Value.absent(),
              }) => TransactionSplitLinesCompanion(
                id: id,
                splitRuleId: splitRuleId,
                lineOrder: lineOrder,
                serviceId: serviceId,
                supplierIdOverride: supplierIdOverride,
                descriptionOverride: descriptionOverride,
                manualReviewOverride: manualReviewOverride,
                splitAmount: splitAmount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int splitRuleId,
                Value<int> lineOrder = const Value.absent(),
                Value<int?> serviceId = const Value.absent(),
                Value<int?> supplierIdOverride = const Value.absent(),
                Value<String?> descriptionOverride = const Value.absent(),
                Value<bool?> manualReviewOverride = const Value.absent(),
                Value<double?> splitAmount = const Value.absent(),
              }) => TransactionSplitLinesCompanion.insert(
                id: id,
                splitRuleId: splitRuleId,
                lineOrder: lineOrder,
                serviceId: serviceId,
                supplierIdOverride: supplierIdOverride,
                descriptionOverride: descriptionOverride,
                manualReviewOverride: manualReviewOverride,
                splitAmount: splitAmount,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TransactionSplitLinesTable,
                    TransactionSplitLineRow
                  >(table),
                  $$TransactionSplitLinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                splitRuleId = false,
                serviceId = false,
                supplierIdOverride = false,
              }) {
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
                        if (splitRuleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.splitRuleId,
                            referencedTable:
                                $$TransactionSplitLinesTableReferences
                                    ._splitRuleIdTable(db),
                            referencedColumn:
                                $$TransactionSplitLinesTableReferences
                                    ._splitRuleIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (serviceId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.serviceId,
                            referencedTable:
                                $$TransactionSplitLinesTableReferences
                                    ._serviceIdTable(db),
                            referencedColumn:
                                $$TransactionSplitLinesTableReferences
                                    ._serviceIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (supplierIdOverride) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierIdOverride,
                            referencedTable:
                                $$TransactionSplitLinesTableReferences
                                    ._supplierIdOverrideTable(db),
                            referencedColumn:
                                $$TransactionSplitLinesTableReferences
                                    ._supplierIdOverrideTable(db)
                                    .id,
                          ) as T;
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

typedef $$TransactionSplitLinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionSplitLinesTable,
      TransactionSplitLineRow,
      $$TransactionSplitLinesTableFilterComposer,
      $$TransactionSplitLinesTableOrderingComposer,
      $$TransactionSplitLinesTableAnnotationComposer,
      $$TransactionSplitLinesTableCreateCompanionBuilder,
      $$TransactionSplitLinesTableUpdateCompanionBuilder,
      (TransactionSplitLineRow, $$TransactionSplitLinesTableReferences),
      TransactionSplitLineRow,
      PrefetchHooks Function({
        bool splitRuleId,
        bool serviceId,
        bool supplierIdOverride,
      })
    >;
typedef $$StagedRawTransactionsTableCreateCompanionBuilder =
    StagedRawTransactionsCompanion Function({
      Value<int> id,
      required int periodId,
      required int rawRowIndex,
      required DateTime transactionDate,
      required double amount,
      required String accountNumber,
      required String transactionType,
      required String transactionDetails,
      Value<double?> balance,
      Value<String?> category,
      Value<String?> merchantName,
      Value<DateTime?> processedOn,
    });
typedef $$StagedRawTransactionsTableUpdateCompanionBuilder =
    StagedRawTransactionsCompanion Function({
      Value<int> id,
      Value<int> periodId,
      Value<int> rawRowIndex,
      Value<DateTime> transactionDate,
      Value<double> amount,
      Value<String> accountNumber,
      Value<String> transactionType,
      Value<String> transactionDetails,
      Value<double?> balance,
      Value<String?> category,
      Value<String?> merchantName,
      Value<DateTime?> processedOn,
    });

final class $$StagedRawTransactionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $StagedRawTransactionsTable,
          StagedRawTransactionRow
        > {
  $$StagedRawTransactionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProcessingPeriodsTable _periodIdTable(_$AppDatabase db) =>
      db.processingPeriods.createAlias(
        'staged_raw_transactions__period_id__processing_periods__id',
      );

  $$ProcessingPeriodsTableProcessedTableManager get periodId {
    final $_column = $_itemColumn<int>('period_id')!;

    final manager = $$ProcessingPeriodsTableTableManager(
      $_db,
      $_db.processingPeriods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_periodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StagedRawTransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $StagedRawTransactionsTable> {
  $$StagedRawTransactionsTableFilterComposer({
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

  ColumnFilters<int> get rawRowIndex => $composableBuilder(
    column: $table.rawRowIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionDetails => $composableBuilder(
    column: $table.transactionDetails,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get merchantName => $composableBuilder(
    column: $table.merchantName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get processedOn => $composableBuilder(
    column: $table.processedOn,
    builder: (column) => ColumnFilters(column),
  );

  $$ProcessingPeriodsTableFilterComposer get periodId {
    final $$ProcessingPeriodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.processingPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProcessingPeriodsTableFilterComposer(
            $db: $db,
            $table: $db.processingPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StagedRawTransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $StagedRawTransactionsTable> {
  $$StagedRawTransactionsTableOrderingComposer({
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

  ColumnOrderings<int> get rawRowIndex => $composableBuilder(
    column: $table.rawRowIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionDetails => $composableBuilder(
    column: $table.transactionDetails,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get merchantName => $composableBuilder(
    column: $table.merchantName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get processedOn => $composableBuilder(
    column: $table.processedOn,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProcessingPeriodsTableOrderingComposer get periodId {
    final $$ProcessingPeriodsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.processingPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProcessingPeriodsTableOrderingComposer(
            $db: $db,
            $table: $db.processingPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StagedRawTransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StagedRawTransactionsTable> {
  $$StagedRawTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get rawRowIndex => $composableBuilder(
    column: $table.rawRowIndex,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transactionDetails => $composableBuilder(
    column: $table.transactionDetails,
    builder: (column) => column,
  );

  GeneratedColumn<double> get balance =>
      $composableBuilder(column: $table.balance, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get merchantName => $composableBuilder(
    column: $table.merchantName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get processedOn => $composableBuilder(
    column: $table.processedOn,
    builder: (column) => column,
  );

  $$ProcessingPeriodsTableAnnotationComposer get periodId {
    final $$ProcessingPeriodsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.periodId,
          referencedTable: $db.processingPeriods,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProcessingPeriodsTableAnnotationComposer(
                $db: $db,
                $table: $db.processingPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$StagedRawTransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StagedRawTransactionsTable,
          StagedRawTransactionRow,
          $$StagedRawTransactionsTableFilterComposer,
          $$StagedRawTransactionsTableOrderingComposer,
          $$StagedRawTransactionsTableAnnotationComposer,
          $$StagedRawTransactionsTableCreateCompanionBuilder,
          $$StagedRawTransactionsTableUpdateCompanionBuilder,
          (StagedRawTransactionRow, $$StagedRawTransactionsTableReferences),
          StagedRawTransactionRow,
          PrefetchHooks Function({bool periodId})
        > {
  $$StagedRawTransactionsTableTableManager(
    _$AppDatabase db,
    $StagedRawTransactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StagedRawTransactionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$StagedRawTransactionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$StagedRawTransactionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> periodId = const Value.absent(),
                Value<int> rawRowIndex = const Value.absent(),
                Value<DateTime> transactionDate = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> accountNumber = const Value.absent(),
                Value<String> transactionType = const Value.absent(),
                Value<String> transactionDetails = const Value.absent(),
                Value<double?> balance = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> merchantName = const Value.absent(),
                Value<DateTime?> processedOn = const Value.absent(),
              }) => StagedRawTransactionsCompanion(
                id: id,
                periodId: periodId,
                rawRowIndex: rawRowIndex,
                transactionDate: transactionDate,
                amount: amount,
                accountNumber: accountNumber,
                transactionType: transactionType,
                transactionDetails: transactionDetails,
                balance: balance,
                category: category,
                merchantName: merchantName,
                processedOn: processedOn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int periodId,
                required int rawRowIndex,
                required DateTime transactionDate,
                required double amount,
                required String accountNumber,
                required String transactionType,
                required String transactionDetails,
                Value<double?> balance = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> merchantName = const Value.absent(),
                Value<DateTime?> processedOn = const Value.absent(),
              }) => StagedRawTransactionsCompanion.insert(
                id: id,
                periodId: periodId,
                rawRowIndex: rawRowIndex,
                transactionDate: transactionDate,
                amount: amount,
                accountNumber: accountNumber,
                transactionType: transactionType,
                transactionDetails: transactionDetails,
                balance: balance,
                category: category,
                merchantName: merchantName,
                processedOn: processedOn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $StagedRawTransactionsTable,
                    StagedRawTransactionRow
                  >(table),
                  $$StagedRawTransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({periodId = false}) {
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
                    if (periodId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.periodId,
                        referencedTable: $$StagedRawTransactionsTableReferences
                            ._periodIdTable(db),
                        referencedColumn: $$StagedRawTransactionsTableReferences
                            ._periodIdTable(db)
                            .id,
                      ) as T;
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

typedef $$StagedRawTransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StagedRawTransactionsTable,
      StagedRawTransactionRow,
      $$StagedRawTransactionsTableFilterComposer,
      $$StagedRawTransactionsTableOrderingComposer,
      $$StagedRawTransactionsTableAnnotationComposer,
      $$StagedRawTransactionsTableCreateCompanionBuilder,
      $$StagedRawTransactionsTableUpdateCompanionBuilder,
      (StagedRawTransactionRow, $$StagedRawTransactionsTableReferences),
      StagedRawTransactionRow,
      PrefetchHooks Function({bool periodId})
    >;
typedef $$StagedTransactionsTableCreateCompanionBuilder =
    StagedTransactionsCompanion Function({
      Value<int> id,
      required int periodId,
      required int rawRowIndex,
      Value<int> splitLineIndex,
      required DateTime datePaid,
      required String rawAccountNumber,
      required String transactionType,
      required String transactionDetails,
      Value<String?> merchantName,
      Value<String?> category,
      required double rawAmount,
      Value<double?> balance,
      Value<DateTime?> processedOn,
      Value<int?> accountId,
      Value<int?> supplierId,
      Value<int?> providerId,
      Value<int?> serviceId,
      Value<int?> mappingRuleId,
      Value<String?> description,
      Value<String?> referenceNumber,
      required double amount,
      Value<bool> isDropped,
      Value<bool> isUnmapped,
      Value<bool> needsManualReview,
      Value<bool> isSplitChild,
    });
typedef $$StagedTransactionsTableUpdateCompanionBuilder =
    StagedTransactionsCompanion Function({
      Value<int> id,
      Value<int> periodId,
      Value<int> rawRowIndex,
      Value<int> splitLineIndex,
      Value<DateTime> datePaid,
      Value<String> rawAccountNumber,
      Value<String> transactionType,
      Value<String> transactionDetails,
      Value<String?> merchantName,
      Value<String?> category,
      Value<double> rawAmount,
      Value<double?> balance,
      Value<DateTime?> processedOn,
      Value<int?> accountId,
      Value<int?> supplierId,
      Value<int?> providerId,
      Value<int?> serviceId,
      Value<int?> mappingRuleId,
      Value<String?> description,
      Value<String?> referenceNumber,
      Value<double> amount,
      Value<bool> isDropped,
      Value<bool> isUnmapped,
      Value<bool> needsManualReview,
      Value<bool> isSplitChild,
    });

final class $$StagedTransactionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $StagedTransactionsTable,
          StagedTransactionRow
        > {
  $$StagedTransactionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProcessingPeriodsTable _periodIdTable(_$AppDatabase db) => db
      .processingPeriods
      .createAlias('staged_transactions__period_id__processing_periods__id');

  $$ProcessingPeriodsTableProcessedTableManager get periodId {
    final $_column = $_itemColumn<int>('period_id')!;

    final manager = $$ProcessingPeriodsTableTableManager(
      $_db,
      $_db.processingPeriods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_periodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AccountsTable _accountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('staged_transactions__account_id__accounts__id');

  $$AccountsTableProcessedTableManager? get accountId {
    final $_column = $_itemColumn<int>('account_id');
    if ($_column == null) return null;
    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SuppliersTable _supplierIdTable(_$AppDatabase db) => db.suppliers
      .createAlias('staged_transactions__supplier_id__suppliers__id');

  $$SuppliersTableProcessedTableManager? get supplierId {
    final $_column = $_itemColumn<int>('supplier_id');
    if ($_column == null) return null;
    final manager = $$SuppliersTableTableManager(
      $_db,
      $_db.suppliers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProvidersTable _providerIdTable(_$AppDatabase db) => db.providers
      .createAlias('staged_transactions__provider_id__providers__id');

  $$ProvidersTableProcessedTableManager? get providerId {
    final $_column = $_itemColumn<int>('provider_id');
    if ($_column == null) return null;
    final manager = $$ProvidersTableTableManager(
      $_db,
      $_db.providers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_providerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ServicesTable _serviceIdTable(_$AppDatabase db) =>
      db.services.createAlias('staged_transactions__service_id__services__id');

  $$ServicesTableProcessedTableManager? get serviceId {
    final $_column = $_itemColumn<int>('service_id');
    if ($_column == null) return null;
    final manager = $$ServicesTableTableManager(
      $_db,
      $_db.services,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_serviceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TransactionMappingRulesTable _mappingRuleIdTable(_$AppDatabase db) =>
      db.transactionMappingRules.createAlias(
        'staged_transactions__mapping_rule_id__transaction_mapping_rules__id',
      );

  $$TransactionMappingRulesTableProcessedTableManager? get mappingRuleId {
    final $_column = $_itemColumn<int>('mapping_rule_id');
    if ($_column == null) return null;
    final manager = $$TransactionMappingRulesTableTableManager(
      $_db,
      $_db.transactionMappingRules,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mappingRuleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StagedTransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $StagedTransactionsTable> {
  $$StagedTransactionsTableFilterComposer({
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

  ColumnFilters<int> get rawRowIndex => $composableBuilder(
    column: $table.rawRowIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get splitLineIndex => $composableBuilder(
    column: $table.splitLineIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get datePaid => $composableBuilder(
    column: $table.datePaid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawAccountNumber => $composableBuilder(
    column: $table.rawAccountNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionDetails => $composableBuilder(
    column: $table.transactionDetails,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get merchantName => $composableBuilder(
    column: $table.merchantName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rawAmount => $composableBuilder(
    column: $table.rawAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get processedOn => $composableBuilder(
    column: $table.processedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceNumber => $composableBuilder(
    column: $table.referenceNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDropped => $composableBuilder(
    column: $table.isDropped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUnmapped => $composableBuilder(
    column: $table.isUnmapped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get needsManualReview => $composableBuilder(
    column: $table.needsManualReview,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSplitChild => $composableBuilder(
    column: $table.isSplitChild,
    builder: (column) => ColumnFilters(column),
  );

  $$ProcessingPeriodsTableFilterComposer get periodId {
    final $$ProcessingPeriodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.processingPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProcessingPeriodsTableFilterComposer(
            $db: $db,
            $table: $db.processingPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableFilterComposer get supplierId {
    final $$SuppliersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableFilterComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProvidersTableFilterComposer get providerId {
    final $$ProvidersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableFilterComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServicesTableFilterComposer get serviceId {
    final $$ServicesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.services,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicesTableFilterComposer(
            $db: $db,
            $table: $db.services,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransactionMappingRulesTableFilterComposer get mappingRuleId {
    final $$TransactionMappingRulesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.mappingRuleId,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableFilterComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$StagedTransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $StagedTransactionsTable> {
  $$StagedTransactionsTableOrderingComposer({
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

  ColumnOrderings<int> get rawRowIndex => $composableBuilder(
    column: $table.rawRowIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get splitLineIndex => $composableBuilder(
    column: $table.splitLineIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get datePaid => $composableBuilder(
    column: $table.datePaid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawAccountNumber => $composableBuilder(
    column: $table.rawAccountNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionDetails => $composableBuilder(
    column: $table.transactionDetails,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get merchantName => $composableBuilder(
    column: $table.merchantName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rawAmount => $composableBuilder(
    column: $table.rawAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get processedOn => $composableBuilder(
    column: $table.processedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceNumber => $composableBuilder(
    column: $table.referenceNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDropped => $composableBuilder(
    column: $table.isDropped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUnmapped => $composableBuilder(
    column: $table.isUnmapped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get needsManualReview => $composableBuilder(
    column: $table.needsManualReview,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSplitChild => $composableBuilder(
    column: $table.isSplitChild,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProcessingPeriodsTableOrderingComposer get periodId {
    final $$ProcessingPeriodsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.processingPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProcessingPeriodsTableOrderingComposer(
            $db: $db,
            $table: $db.processingPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableOrderingComposer get supplierId {
    final $$SuppliersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableOrderingComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProvidersTableOrderingComposer get providerId {
    final $$ProvidersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableOrderingComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServicesTableOrderingComposer get serviceId {
    final $$ServicesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.services,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicesTableOrderingComposer(
            $db: $db,
            $table: $db.services,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransactionMappingRulesTableOrderingComposer get mappingRuleId {
    final $$TransactionMappingRulesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.mappingRuleId,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableOrderingComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$StagedTransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StagedTransactionsTable> {
  $$StagedTransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get rawRowIndex => $composableBuilder(
    column: $table.rawRowIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get splitLineIndex => $composableBuilder(
    column: $table.splitLineIndex,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get datePaid =>
      $composableBuilder(column: $table.datePaid, builder: (column) => column);

  GeneratedColumn<String> get rawAccountNumber => $composableBuilder(
    column: $table.rawAccountNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transactionDetails => $composableBuilder(
    column: $table.transactionDetails,
    builder: (column) => column,
  );

  GeneratedColumn<String> get merchantName => $composableBuilder(
    column: $table.merchantName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get rawAmount =>
      $composableBuilder(column: $table.rawAmount, builder: (column) => column);

  GeneratedColumn<double> get balance =>
      $composableBuilder(column: $table.balance, builder: (column) => column);

  GeneratedColumn<DateTime> get processedOn => $composableBuilder(
    column: $table.processedOn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceNumber => $composableBuilder(
    column: $table.referenceNumber,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<bool> get isDropped =>
      $composableBuilder(column: $table.isDropped, builder: (column) => column);

  GeneratedColumn<bool> get isUnmapped => $composableBuilder(
    column: $table.isUnmapped,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get needsManualReview => $composableBuilder(
    column: $table.needsManualReview,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSplitChild => $composableBuilder(
    column: $table.isSplitChild,
    builder: (column) => column,
  );

  $$ProcessingPeriodsTableAnnotationComposer get periodId {
    final $$ProcessingPeriodsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.periodId,
          referencedTable: $db.processingPeriods,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProcessingPeriodsTableAnnotationComposer(
                $db: $db,
                $table: $db.processingPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableAnnotationComposer get supplierId {
    final $$SuppliersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProvidersTableAnnotationComposer get providerId {
    final $$ProvidersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableAnnotationComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServicesTableAnnotationComposer get serviceId {
    final $$ServicesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.services,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicesTableAnnotationComposer(
            $db: $db,
            $table: $db.services,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TransactionMappingRulesTableAnnotationComposer get mappingRuleId {
    final $$TransactionMappingRulesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.mappingRuleId,
          referencedTable: $db.transactionMappingRules,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionMappingRulesTableAnnotationComposer(
                $db: $db,
                $table: $db.transactionMappingRules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$StagedTransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StagedTransactionsTable,
          StagedTransactionRow,
          $$StagedTransactionsTableFilterComposer,
          $$StagedTransactionsTableOrderingComposer,
          $$StagedTransactionsTableAnnotationComposer,
          $$StagedTransactionsTableCreateCompanionBuilder,
          $$StagedTransactionsTableUpdateCompanionBuilder,
          (StagedTransactionRow, $$StagedTransactionsTableReferences),
          StagedTransactionRow,
          PrefetchHooks Function({
            bool periodId,
            bool accountId,
            bool supplierId,
            bool providerId,
            bool serviceId,
            bool mappingRuleId,
          })
        > {
  $$StagedTransactionsTableTableManager(
    _$AppDatabase db,
    $StagedTransactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StagedTransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StagedTransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StagedTransactionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> periodId = const Value.absent(),
                Value<int> rawRowIndex = const Value.absent(),
                Value<int> splitLineIndex = const Value.absent(),
                Value<DateTime> datePaid = const Value.absent(),
                Value<String> rawAccountNumber = const Value.absent(),
                Value<String> transactionType = const Value.absent(),
                Value<String> transactionDetails = const Value.absent(),
                Value<String?> merchantName = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<double> rawAmount = const Value.absent(),
                Value<double?> balance = const Value.absent(),
                Value<DateTime?> processedOn = const Value.absent(),
                Value<int?> accountId = const Value.absent(),
                Value<int?> supplierId = const Value.absent(),
                Value<int?> providerId = const Value.absent(),
                Value<int?> serviceId = const Value.absent(),
                Value<int?> mappingRuleId = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> referenceNumber = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<bool> isDropped = const Value.absent(),
                Value<bool> isUnmapped = const Value.absent(),
                Value<bool> needsManualReview = const Value.absent(),
                Value<bool> isSplitChild = const Value.absent(),
              }) => StagedTransactionsCompanion(
                id: id,
                periodId: periodId,
                rawRowIndex: rawRowIndex,
                splitLineIndex: splitLineIndex,
                datePaid: datePaid,
                rawAccountNumber: rawAccountNumber,
                transactionType: transactionType,
                transactionDetails: transactionDetails,
                merchantName: merchantName,
                category: category,
                rawAmount: rawAmount,
                balance: balance,
                processedOn: processedOn,
                accountId: accountId,
                supplierId: supplierId,
                providerId: providerId,
                serviceId: serviceId,
                mappingRuleId: mappingRuleId,
                description: description,
                referenceNumber: referenceNumber,
                amount: amount,
                isDropped: isDropped,
                isUnmapped: isUnmapped,
                needsManualReview: needsManualReview,
                isSplitChild: isSplitChild,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int periodId,
                required int rawRowIndex,
                Value<int> splitLineIndex = const Value.absent(),
                required DateTime datePaid,
                required String rawAccountNumber,
                required String transactionType,
                required String transactionDetails,
                Value<String?> merchantName = const Value.absent(),
                Value<String?> category = const Value.absent(),
                required double rawAmount,
                Value<double?> balance = const Value.absent(),
                Value<DateTime?> processedOn = const Value.absent(),
                Value<int?> accountId = const Value.absent(),
                Value<int?> supplierId = const Value.absent(),
                Value<int?> providerId = const Value.absent(),
                Value<int?> serviceId = const Value.absent(),
                Value<int?> mappingRuleId = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> referenceNumber = const Value.absent(),
                required double amount,
                Value<bool> isDropped = const Value.absent(),
                Value<bool> isUnmapped = const Value.absent(),
                Value<bool> needsManualReview = const Value.absent(),
                Value<bool> isSplitChild = const Value.absent(),
              }) => StagedTransactionsCompanion.insert(
                id: id,
                periodId: periodId,
                rawRowIndex: rawRowIndex,
                splitLineIndex: splitLineIndex,
                datePaid: datePaid,
                rawAccountNumber: rawAccountNumber,
                transactionType: transactionType,
                transactionDetails: transactionDetails,
                merchantName: merchantName,
                category: category,
                rawAmount: rawAmount,
                balance: balance,
                processedOn: processedOn,
                accountId: accountId,
                supplierId: supplierId,
                providerId: providerId,
                serviceId: serviceId,
                mappingRuleId: mappingRuleId,
                description: description,
                referenceNumber: referenceNumber,
                amount: amount,
                isDropped: isDropped,
                isUnmapped: isUnmapped,
                needsManualReview: needsManualReview,
                isSplitChild: isSplitChild,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StagedTransactionsTable, StagedTransactionRow>(
                    table,
                  ),
                  $$StagedTransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                periodId = false,
                accountId = false,
                supplierId = false,
                providerId = false,
                serviceId = false,
                mappingRuleId = false,
              }) {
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
                        if (periodId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.periodId,
                            referencedTable: $$StagedTransactionsTableReferences
                                ._periodIdTable(db),
                            referencedColumn:
                                $$StagedTransactionsTableReferences
                                    ._periodIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (accountId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.accountId,
                            referencedTable: $$StagedTransactionsTableReferences
                                ._accountIdTable(db),
                            referencedColumn:
                                $$StagedTransactionsTableReferences
                                    ._accountIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (supplierId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierId,
                            referencedTable: $$StagedTransactionsTableReferences
                                ._supplierIdTable(db),
                            referencedColumn:
                                $$StagedTransactionsTableReferences
                                    ._supplierIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (providerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.providerId,
                            referencedTable: $$StagedTransactionsTableReferences
                                ._providerIdTable(db),
                            referencedColumn:
                                $$StagedTransactionsTableReferences
                                    ._providerIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (serviceId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.serviceId,
                            referencedTable: $$StagedTransactionsTableReferences
                                ._serviceIdTable(db),
                            referencedColumn:
                                $$StagedTransactionsTableReferences
                                    ._serviceIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (mappingRuleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.mappingRuleId,
                            referencedTable: $$StagedTransactionsTableReferences
                                ._mappingRuleIdTable(db),
                            referencedColumn:
                                $$StagedTransactionsTableReferences
                                    ._mappingRuleIdTable(db)
                                    .id,
                          ) as T;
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

typedef $$StagedTransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StagedTransactionsTable,
      StagedTransactionRow,
      $$StagedTransactionsTableFilterComposer,
      $$StagedTransactionsTableOrderingComposer,
      $$StagedTransactionsTableAnnotationComposer,
      $$StagedTransactionsTableCreateCompanionBuilder,
      $$StagedTransactionsTableUpdateCompanionBuilder,
      (StagedTransactionRow, $$StagedTransactionsTableReferences),
      StagedTransactionRow,
      PrefetchHooks Function({
        bool periodId,
        bool accountId,
        bool supplierId,
        bool providerId,
        bool serviceId,
        bool mappingRuleId,
      })
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      Value<int?> periodId,
      required DateTime datePaid,
      Value<DateTime?> dateIssued,
      required DateTime dateApplied,
      required int accountId,
      required int supplierId,
      Value<int?> providerId,
      required int serviceId,
      Value<String?> referenceNumber,
      Value<String?> description,
      required double amount,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      Value<int?> periodId,
      Value<DateTime> datePaid,
      Value<DateTime?> dateIssued,
      Value<DateTime> dateApplied,
      Value<int> accountId,
      Value<int> supplierId,
      Value<int?> providerId,
      Value<int> serviceId,
      Value<String?> referenceNumber,
      Value<String?> description,
      Value<double> amount,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$TransactionsTableReferences
    extends BaseReferences<_$AppDatabase, $TransactionsTable, TransactionRow> {
  $$TransactionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProcessingPeriodsTable _periodIdTable(_$AppDatabase db) => db
      .processingPeriods
      .createAlias('transactions__period_id__processing_periods__id');

  $$ProcessingPeriodsTableProcessedTableManager? get periodId {
    final $_column = $_itemColumn<int>('period_id');
    if ($_column == null) return null;
    final manager = $$ProcessingPeriodsTableTableManager(
      $_db,
      $_db.processingPeriods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_periodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AccountsTable _accountIdTable(_$AppDatabase db) =>
      db.accounts.createAlias('transactions__account_id__accounts__id');

  $$AccountsTableProcessedTableManager get accountId {
    final $_column = $_itemColumn<int>('account_id')!;

    final manager = $$AccountsTableTableManager(
      $_db,
      $_db.accounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SuppliersTable _supplierIdTable(_$AppDatabase db) =>
      db.suppliers.createAlias('transactions__supplier_id__suppliers__id');

  $$SuppliersTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<int>('supplier_id')!;

    final manager = $$SuppliersTableTableManager(
      $_db,
      $_db.suppliers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProvidersTable _providerIdTable(_$AppDatabase db) =>
      db.providers.createAlias('transactions__provider_id__providers__id');

  $$ProvidersTableProcessedTableManager? get providerId {
    final $_column = $_itemColumn<int>('provider_id');
    if ($_column == null) return null;
    final manager = $$ProvidersTableTableManager(
      $_db,
      $_db.providers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_providerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ServicesTable _serviceIdTable(_$AppDatabase db) =>
      db.services.createAlias('transactions__service_id__services__id');

  $$ServicesTableProcessedTableManager get serviceId {
    final $_column = $_itemColumn<int>('service_id')!;

    final manager = $$ServicesTableTableManager(
      $_db,
      $_db.services,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_serviceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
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

  ColumnFilters<DateTime> get datePaid => $composableBuilder(
    column: $table.datePaid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateIssued => $composableBuilder(
    column: $table.dateIssued,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateApplied => $composableBuilder(
    column: $table.dateApplied,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceNumber => $composableBuilder(
    column: $table.referenceNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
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

  $$ProcessingPeriodsTableFilterComposer get periodId {
    final $$ProcessingPeriodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.processingPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProcessingPeriodsTableFilterComposer(
            $db: $db,
            $table: $db.processingPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableFilterComposer get accountId {
    final $$AccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableFilterComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableFilterComposer get supplierId {
    final $$SuppliersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableFilterComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProvidersTableFilterComposer get providerId {
    final $$ProvidersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableFilterComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServicesTableFilterComposer get serviceId {
    final $$ServicesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.services,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicesTableFilterComposer(
            $db: $db,
            $table: $db.services,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get datePaid => $composableBuilder(
    column: $table.datePaid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateIssued => $composableBuilder(
    column: $table.dateIssued,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateApplied => $composableBuilder(
    column: $table.dateApplied,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceNumber => $composableBuilder(
    column: $table.referenceNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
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

  $$ProcessingPeriodsTableOrderingComposer get periodId {
    final $$ProcessingPeriodsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.processingPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProcessingPeriodsTableOrderingComposer(
            $db: $db,
            $table: $db.processingPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AccountsTableOrderingComposer get accountId {
    final $$AccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableOrderingComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableOrderingComposer get supplierId {
    final $$SuppliersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableOrderingComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProvidersTableOrderingComposer get providerId {
    final $$ProvidersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableOrderingComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServicesTableOrderingComposer get serviceId {
    final $$ServicesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.services,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicesTableOrderingComposer(
            $db: $db,
            $table: $db.services,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get datePaid =>
      $composableBuilder(column: $table.datePaid, builder: (column) => column);

  GeneratedColumn<DateTime> get dateIssued => $composableBuilder(
    column: $table.dateIssued,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateApplied => $composableBuilder(
    column: $table.dateApplied,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceNumber => $composableBuilder(
    column: $table.referenceNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProcessingPeriodsTableAnnotationComposer get periodId {
    final $$ProcessingPeriodsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.periodId,
          referencedTable: $db.processingPeriods,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProcessingPeriodsTableAnnotationComposer(
                $db: $db,
                $table: $db.processingPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$AccountsTableAnnotationComposer get accountId {
    final $$AccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.accountId,
      referencedTable: $db.accounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.accounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableAnnotationComposer get supplierId {
    final $$SuppliersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProvidersTableAnnotationComposer get providerId {
    final $$ProvidersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.providerId,
      referencedTable: $db.providers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProvidersTableAnnotationComposer(
            $db: $db,
            $table: $db.providers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServicesTableAnnotationComposer get serviceId {
    final $$ServicesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceId,
      referencedTable: $db.services,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServicesTableAnnotationComposer(
            $db: $db,
            $table: $db.services,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          TransactionRow,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (TransactionRow, $$TransactionsTableReferences),
          TransactionRow,
          PrefetchHooks Function({
            bool periodId,
            bool accountId,
            bool supplierId,
            bool providerId,
            bool serviceId,
          })
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> periodId = const Value.absent(),
                Value<DateTime> datePaid = const Value.absent(),
                Value<DateTime?> dateIssued = const Value.absent(),
                Value<DateTime> dateApplied = const Value.absent(),
                Value<int> accountId = const Value.absent(),
                Value<int> supplierId = const Value.absent(),
                Value<int?> providerId = const Value.absent(),
                Value<int> serviceId = const Value.absent(),
                Value<String?> referenceNumber = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TransactionsCompanion(
                id: id,
                periodId: periodId,
                datePaid: datePaid,
                dateIssued: dateIssued,
                dateApplied: dateApplied,
                accountId: accountId,
                supplierId: supplierId,
                providerId: providerId,
                serviceId: serviceId,
                referenceNumber: referenceNumber,
                description: description,
                amount: amount,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> periodId = const Value.absent(),
                required DateTime datePaid,
                Value<DateTime?> dateIssued = const Value.absent(),
                required DateTime dateApplied,
                required int accountId,
                required int supplierId,
                Value<int?> providerId = const Value.absent(),
                required int serviceId,
                Value<String?> referenceNumber = const Value.absent(),
                Value<String?> description = const Value.absent(),
                required double amount,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TransactionsCompanion.insert(
                id: id,
                periodId: periodId,
                datePaid: datePaid,
                dateIssued: dateIssued,
                dateApplied: dateApplied,
                accountId: accountId,
                supplierId: supplierId,
                providerId: providerId,
                serviceId: serviceId,
                referenceNumber: referenceNumber,
                description: description,
                amount: amount,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TransactionsTable, TransactionRow>(table),
                  $$TransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                periodId = false,
                accountId = false,
                supplierId = false,
                providerId = false,
                serviceId = false,
              }) {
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
                        if (periodId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.periodId,
                            referencedTable: $$TransactionsTableReferences
                                ._periodIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._periodIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (accountId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.accountId,
                            referencedTable: $$TransactionsTableReferences
                                ._accountIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._accountIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (supplierId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.supplierId,
                            referencedTable: $$TransactionsTableReferences
                                ._supplierIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._supplierIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (providerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.providerId,
                            referencedTable: $$TransactionsTableReferences
                                ._providerIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._providerIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (serviceId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.serviceId,
                            referencedTable: $$TransactionsTableReferences
                                ._serviceIdTable(db),
                            referencedColumn: $$TransactionsTableReferences
                                ._serviceIdTable(db)
                                .id,
                          ) as T;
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

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      TransactionRow,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (TransactionRow, $$TransactionsTableReferences),
      TransactionRow,
      PrefetchHooks Function({
        bool periodId,
        bool accountId,
        bool supplierId,
        bool providerId,
        bool serviceId,
      })
    >;
typedef $$ElectricityBillsTableCreateCompanionBuilder =
    ElectricityBillsCompanion Function({
      Value<int> id,
      required DateTime startDate,
      required DateTime endDate,
      Value<String?> retailer,
      Value<String?> planName,
      Value<double> peakAmount,
      Value<double> offPeakAmount,
      Value<double> shoulderAmount,
      Value<double> dailySupplyAmount,
      Value<double> solarExportAmount,
      Value<double> billReliefAmount,
      Value<double> creditNonBillableAmount,
      Value<double> reversedChargeAmount,
      Value<double?> peakKwh,
      Value<double?> offPeakKwh,
      Value<double?> shoulderKwh,
      Value<double?> solarExportKwh,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$ElectricityBillsTableUpdateCompanionBuilder =
    ElectricityBillsCompanion Function({
      Value<int> id,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<String?> retailer,
      Value<String?> planName,
      Value<double> peakAmount,
      Value<double> offPeakAmount,
      Value<double> shoulderAmount,
      Value<double> dailySupplyAmount,
      Value<double> solarExportAmount,
      Value<double> billReliefAmount,
      Value<double> creditNonBillableAmount,
      Value<double> reversedChargeAmount,
      Value<double?> peakKwh,
      Value<double?> offPeakKwh,
      Value<double?> shoulderKwh,
      Value<double?> solarExportKwh,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ElectricityBillsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ElectricityBillsTable,
          ElectricityBillRow
        > {
  $$ElectricityBillsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $ElectricityBillPeriodsTable,
    List<ElectricityBillPeriodRow>
  >
  _electricityBillPeriodsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.electricityBillPeriods,
        aliasName: 'electricity_bills__id__electricity_bill_periods__bill_id',
      );

  $$ElectricityBillPeriodsTableProcessedTableManager
  get electricityBillPeriodsRefs {
    final manager = $$ElectricityBillPeriodsTableTableManager(
      $_db,
      $_db.electricityBillPeriods,
    ).filter((f) => f.billId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _electricityBillPeriodsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ElectricityBillsTableFilterComposer
    extends Composer<_$AppDatabase, $ElectricityBillsTable> {
  $$ElectricityBillsTableFilterComposer({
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

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get retailer => $composableBuilder(
    column: $table.retailer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planName => $composableBuilder(
    column: $table.planName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get peakAmount => $composableBuilder(
    column: $table.peakAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get offPeakAmount => $composableBuilder(
    column: $table.offPeakAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get shoulderAmount => $composableBuilder(
    column: $table.shoulderAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dailySupplyAmount => $composableBuilder(
    column: $table.dailySupplyAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get solarExportAmount => $composableBuilder(
    column: $table.solarExportAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get billReliefAmount => $composableBuilder(
    column: $table.billReliefAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditNonBillableAmount => $composableBuilder(
    column: $table.creditNonBillableAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get reversedChargeAmount => $composableBuilder(
    column: $table.reversedChargeAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get peakKwh => $composableBuilder(
    column: $table.peakKwh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get offPeakKwh => $composableBuilder(
    column: $table.offPeakKwh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get shoulderKwh => $composableBuilder(
    column: $table.shoulderKwh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get solarExportKwh => $composableBuilder(
    column: $table.solarExportKwh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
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

  Expression<bool> electricityBillPeriodsRefs(
    Expression<bool> Function($$ElectricityBillPeriodsTableFilterComposer f) f,
  ) {
    final $$ElectricityBillPeriodsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.electricityBillPeriods,
          getReferencedColumn: (t) => t.billId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ElectricityBillPeriodsTableFilterComposer(
                $db: $db,
                $table: $db.electricityBillPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ElectricityBillsTableOrderingComposer
    extends Composer<_$AppDatabase, $ElectricityBillsTable> {
  $$ElectricityBillsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get retailer => $composableBuilder(
    column: $table.retailer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planName => $composableBuilder(
    column: $table.planName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get peakAmount => $composableBuilder(
    column: $table.peakAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get offPeakAmount => $composableBuilder(
    column: $table.offPeakAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get shoulderAmount => $composableBuilder(
    column: $table.shoulderAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dailySupplyAmount => $composableBuilder(
    column: $table.dailySupplyAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get solarExportAmount => $composableBuilder(
    column: $table.solarExportAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get billReliefAmount => $composableBuilder(
    column: $table.billReliefAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditNonBillableAmount => $composableBuilder(
    column: $table.creditNonBillableAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get reversedChargeAmount => $composableBuilder(
    column: $table.reversedChargeAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get peakKwh => $composableBuilder(
    column: $table.peakKwh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get offPeakKwh => $composableBuilder(
    column: $table.offPeakKwh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get shoulderKwh => $composableBuilder(
    column: $table.shoulderKwh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get solarExportKwh => $composableBuilder(
    column: $table.solarExportKwh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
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

class $$ElectricityBillsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ElectricityBillsTable> {
  $$ElectricityBillsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get retailer =>
      $composableBuilder(column: $table.retailer, builder: (column) => column);

  GeneratedColumn<String> get planName =>
      $composableBuilder(column: $table.planName, builder: (column) => column);

  GeneratedColumn<double> get peakAmount => $composableBuilder(
    column: $table.peakAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get offPeakAmount => $composableBuilder(
    column: $table.offPeakAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get shoulderAmount => $composableBuilder(
    column: $table.shoulderAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dailySupplyAmount => $composableBuilder(
    column: $table.dailySupplyAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get solarExportAmount => $composableBuilder(
    column: $table.solarExportAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get billReliefAmount => $composableBuilder(
    column: $table.billReliefAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get creditNonBillableAmount => $composableBuilder(
    column: $table.creditNonBillableAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get reversedChargeAmount => $composableBuilder(
    column: $table.reversedChargeAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get peakKwh =>
      $composableBuilder(column: $table.peakKwh, builder: (column) => column);

  GeneratedColumn<double> get offPeakKwh => $composableBuilder(
    column: $table.offPeakKwh,
    builder: (column) => column,
  );

  GeneratedColumn<double> get shoulderKwh => $composableBuilder(
    column: $table.shoulderKwh,
    builder: (column) => column,
  );

  GeneratedColumn<double> get solarExportKwh => $composableBuilder(
    column: $table.solarExportKwh,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> electricityBillPeriodsRefs<T extends Object>(
    Expression<T> Function($$ElectricityBillPeriodsTableAnnotationComposer a) f,
  ) {
    final $$ElectricityBillPeriodsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.electricityBillPeriods,
          getReferencedColumn: (t) => t.billId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ElectricityBillPeriodsTableAnnotationComposer(
                $db: $db,
                $table: $db.electricityBillPeriods,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ElectricityBillsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ElectricityBillsTable,
          ElectricityBillRow,
          $$ElectricityBillsTableFilterComposer,
          $$ElectricityBillsTableOrderingComposer,
          $$ElectricityBillsTableAnnotationComposer,
          $$ElectricityBillsTableCreateCompanionBuilder,
          $$ElectricityBillsTableUpdateCompanionBuilder,
          (ElectricityBillRow, $$ElectricityBillsTableReferences),
          ElectricityBillRow,
          PrefetchHooks Function({bool electricityBillPeriodsRefs})
        > {
  $$ElectricityBillsTableTableManager(
    _$AppDatabase db,
    $ElectricityBillsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ElectricityBillsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ElectricityBillsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ElectricityBillsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<String?> retailer = const Value.absent(),
                Value<String?> planName = const Value.absent(),
                Value<double> peakAmount = const Value.absent(),
                Value<double> offPeakAmount = const Value.absent(),
                Value<double> shoulderAmount = const Value.absent(),
                Value<double> dailySupplyAmount = const Value.absent(),
                Value<double> solarExportAmount = const Value.absent(),
                Value<double> billReliefAmount = const Value.absent(),
                Value<double> creditNonBillableAmount = const Value.absent(),
                Value<double> reversedChargeAmount = const Value.absent(),
                Value<double?> peakKwh = const Value.absent(),
                Value<double?> offPeakKwh = const Value.absent(),
                Value<double?> shoulderKwh = const Value.absent(),
                Value<double?> solarExportKwh = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ElectricityBillsCompanion(
                id: id,
                startDate: startDate,
                endDate: endDate,
                retailer: retailer,
                planName: planName,
                peakAmount: peakAmount,
                offPeakAmount: offPeakAmount,
                shoulderAmount: shoulderAmount,
                dailySupplyAmount: dailySupplyAmount,
                solarExportAmount: solarExportAmount,
                billReliefAmount: billReliefAmount,
                creditNonBillableAmount: creditNonBillableAmount,
                reversedChargeAmount: reversedChargeAmount,
                peakKwh: peakKwh,
                offPeakKwh: offPeakKwh,
                shoulderKwh: shoulderKwh,
                solarExportKwh: solarExportKwh,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime startDate,
                required DateTime endDate,
                Value<String?> retailer = const Value.absent(),
                Value<String?> planName = const Value.absent(),
                Value<double> peakAmount = const Value.absent(),
                Value<double> offPeakAmount = const Value.absent(),
                Value<double> shoulderAmount = const Value.absent(),
                Value<double> dailySupplyAmount = const Value.absent(),
                Value<double> solarExportAmount = const Value.absent(),
                Value<double> billReliefAmount = const Value.absent(),
                Value<double> creditNonBillableAmount = const Value.absent(),
                Value<double> reversedChargeAmount = const Value.absent(),
                Value<double?> peakKwh = const Value.absent(),
                Value<double?> offPeakKwh = const Value.absent(),
                Value<double?> shoulderKwh = const Value.absent(),
                Value<double?> solarExportKwh = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ElectricityBillsCompanion.insert(
                id: id,
                startDate: startDate,
                endDate: endDate,
                retailer: retailer,
                planName: planName,
                peakAmount: peakAmount,
                offPeakAmount: offPeakAmount,
                shoulderAmount: shoulderAmount,
                dailySupplyAmount: dailySupplyAmount,
                solarExportAmount: solarExportAmount,
                billReliefAmount: billReliefAmount,
                creditNonBillableAmount: creditNonBillableAmount,
                reversedChargeAmount: reversedChargeAmount,
                peakKwh: peakKwh,
                offPeakKwh: offPeakKwh,
                shoulderKwh: shoulderKwh,
                solarExportKwh: solarExportKwh,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ElectricityBillsTable, ElectricityBillRow>(
                    table,
                  ),
                  $$ElectricityBillsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({electricityBillPeriodsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (electricityBillPeriodsRefs) db.electricityBillPeriods,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (electricityBillPeriodsRefs)
                    await $_getPrefetchedDataByColumns<
                      ElectricityBillRow,
                      $ElectricityBillsTable,
                      ElectricityBillPeriodRow,
                      $ElectricityBillPeriodsTable
                    >(
                      currentTable: table,
                      referencedTable: $$ElectricityBillsTableReferences
                          ._electricityBillPeriodsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ElectricityBillsTableReferences(
                            db,
                            table,
                            p0,
                          ).electricityBillPeriodsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'bill_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ElectricityBillsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ElectricityBillsTable,
      ElectricityBillRow,
      $$ElectricityBillsTableFilterComposer,
      $$ElectricityBillsTableOrderingComposer,
      $$ElectricityBillsTableAnnotationComposer,
      $$ElectricityBillsTableCreateCompanionBuilder,
      $$ElectricityBillsTableUpdateCompanionBuilder,
      (ElectricityBillRow, $$ElectricityBillsTableReferences),
      ElectricityBillRow,
      PrefetchHooks Function({bool electricityBillPeriodsRefs})
    >;
typedef $$ElectricityBillPeriodsTableCreateCompanionBuilder =
    ElectricityBillPeriodsCompanion Function({
      Value<int> id,
      required int billId,
      Value<int> segmentIndex,
      required DateTime startDate,
      required DateTime endDate,
      required int taxYearEnd,
      required int days,
      Value<double> peakAmount,
      Value<double> offPeakAmount,
      Value<double> shoulderAmount,
      Value<double> dailySupplyAmount,
      Value<double> solarExportAmount,
      Value<double> billReliefAmount,
      Value<double> creditNonBillableAmount,
      Value<double> reversedChargeAmount,
      Value<double?> peakKwh,
      Value<double?> offPeakKwh,
      Value<double?> shoulderKwh,
      Value<double?> solarExportKwh,
    });
typedef $$ElectricityBillPeriodsTableUpdateCompanionBuilder =
    ElectricityBillPeriodsCompanion Function({
      Value<int> id,
      Value<int> billId,
      Value<int> segmentIndex,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<int> taxYearEnd,
      Value<int> days,
      Value<double> peakAmount,
      Value<double> offPeakAmount,
      Value<double> shoulderAmount,
      Value<double> dailySupplyAmount,
      Value<double> solarExportAmount,
      Value<double> billReliefAmount,
      Value<double> creditNonBillableAmount,
      Value<double> reversedChargeAmount,
      Value<double?> peakKwh,
      Value<double?> offPeakKwh,
      Value<double?> shoulderKwh,
      Value<double?> solarExportKwh,
    });

final class $$ElectricityBillPeriodsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ElectricityBillPeriodsTable,
          ElectricityBillPeriodRow
        > {
  $$ElectricityBillPeriodsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ElectricityBillsTable _billIdTable(_$AppDatabase db) => db
      .electricityBills
      .createAlias('electricity_bill_periods__bill_id__electricity_bills__id');

  $$ElectricityBillsTableProcessedTableManager get billId {
    final $_column = $_itemColumn<int>('bill_id')!;

    final manager = $$ElectricityBillsTableTableManager(
      $_db,
      $_db.electricityBills,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_billIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ElectricityBillPeriodsTableFilterComposer
    extends Composer<_$AppDatabase, $ElectricityBillPeriodsTable> {
  $$ElectricityBillPeriodsTableFilterComposer({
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

  ColumnFilters<int> get segmentIndex => $composableBuilder(
    column: $table.segmentIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get taxYearEnd => $composableBuilder(
    column: $table.taxYearEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get days => $composableBuilder(
    column: $table.days,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get peakAmount => $composableBuilder(
    column: $table.peakAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get offPeakAmount => $composableBuilder(
    column: $table.offPeakAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get shoulderAmount => $composableBuilder(
    column: $table.shoulderAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dailySupplyAmount => $composableBuilder(
    column: $table.dailySupplyAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get solarExportAmount => $composableBuilder(
    column: $table.solarExportAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get billReliefAmount => $composableBuilder(
    column: $table.billReliefAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditNonBillableAmount => $composableBuilder(
    column: $table.creditNonBillableAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get reversedChargeAmount => $composableBuilder(
    column: $table.reversedChargeAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get peakKwh => $composableBuilder(
    column: $table.peakKwh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get offPeakKwh => $composableBuilder(
    column: $table.offPeakKwh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get shoulderKwh => $composableBuilder(
    column: $table.shoulderKwh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get solarExportKwh => $composableBuilder(
    column: $table.solarExportKwh,
    builder: (column) => ColumnFilters(column),
  );

  $$ElectricityBillsTableFilterComposer get billId {
    final $$ElectricityBillsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.billId,
      referencedTable: $db.electricityBills,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ElectricityBillsTableFilterComposer(
            $db: $db,
            $table: $db.electricityBills,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ElectricityBillPeriodsTableOrderingComposer
    extends Composer<_$AppDatabase, $ElectricityBillPeriodsTable> {
  $$ElectricityBillPeriodsTableOrderingComposer({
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

  ColumnOrderings<int> get segmentIndex => $composableBuilder(
    column: $table.segmentIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get taxYearEnd => $composableBuilder(
    column: $table.taxYearEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get days => $composableBuilder(
    column: $table.days,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get peakAmount => $composableBuilder(
    column: $table.peakAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get offPeakAmount => $composableBuilder(
    column: $table.offPeakAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get shoulderAmount => $composableBuilder(
    column: $table.shoulderAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dailySupplyAmount => $composableBuilder(
    column: $table.dailySupplyAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get solarExportAmount => $composableBuilder(
    column: $table.solarExportAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get billReliefAmount => $composableBuilder(
    column: $table.billReliefAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditNonBillableAmount => $composableBuilder(
    column: $table.creditNonBillableAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get reversedChargeAmount => $composableBuilder(
    column: $table.reversedChargeAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get peakKwh => $composableBuilder(
    column: $table.peakKwh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get offPeakKwh => $composableBuilder(
    column: $table.offPeakKwh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get shoulderKwh => $composableBuilder(
    column: $table.shoulderKwh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get solarExportKwh => $composableBuilder(
    column: $table.solarExportKwh,
    builder: (column) => ColumnOrderings(column),
  );

  $$ElectricityBillsTableOrderingComposer get billId {
    final $$ElectricityBillsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.billId,
      referencedTable: $db.electricityBills,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ElectricityBillsTableOrderingComposer(
            $db: $db,
            $table: $db.electricityBills,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ElectricityBillPeriodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ElectricityBillPeriodsTable> {
  $$ElectricityBillPeriodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get segmentIndex => $composableBuilder(
    column: $table.segmentIndex,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<int> get taxYearEnd => $composableBuilder(
    column: $table.taxYearEnd,
    builder: (column) => column,
  );

  GeneratedColumn<int> get days =>
      $composableBuilder(column: $table.days, builder: (column) => column);

  GeneratedColumn<double> get peakAmount => $composableBuilder(
    column: $table.peakAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get offPeakAmount => $composableBuilder(
    column: $table.offPeakAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get shoulderAmount => $composableBuilder(
    column: $table.shoulderAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dailySupplyAmount => $composableBuilder(
    column: $table.dailySupplyAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get solarExportAmount => $composableBuilder(
    column: $table.solarExportAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get billReliefAmount => $composableBuilder(
    column: $table.billReliefAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get creditNonBillableAmount => $composableBuilder(
    column: $table.creditNonBillableAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get reversedChargeAmount => $composableBuilder(
    column: $table.reversedChargeAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get peakKwh =>
      $composableBuilder(column: $table.peakKwh, builder: (column) => column);

  GeneratedColumn<double> get offPeakKwh => $composableBuilder(
    column: $table.offPeakKwh,
    builder: (column) => column,
  );

  GeneratedColumn<double> get shoulderKwh => $composableBuilder(
    column: $table.shoulderKwh,
    builder: (column) => column,
  );

  GeneratedColumn<double> get solarExportKwh => $composableBuilder(
    column: $table.solarExportKwh,
    builder: (column) => column,
  );

  $$ElectricityBillsTableAnnotationComposer get billId {
    final $$ElectricityBillsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.billId,
      referencedTable: $db.electricityBills,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ElectricityBillsTableAnnotationComposer(
            $db: $db,
            $table: $db.electricityBills,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ElectricityBillPeriodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ElectricityBillPeriodsTable,
          ElectricityBillPeriodRow,
          $$ElectricityBillPeriodsTableFilterComposer,
          $$ElectricityBillPeriodsTableOrderingComposer,
          $$ElectricityBillPeriodsTableAnnotationComposer,
          $$ElectricityBillPeriodsTableCreateCompanionBuilder,
          $$ElectricityBillPeriodsTableUpdateCompanionBuilder,
          (ElectricityBillPeriodRow, $$ElectricityBillPeriodsTableReferences),
          ElectricityBillPeriodRow,
          PrefetchHooks Function({bool billId})
        > {
  $$ElectricityBillPeriodsTableTableManager(
    _$AppDatabase db,
    $ElectricityBillPeriodsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ElectricityBillPeriodsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ElectricityBillPeriodsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ElectricityBillPeriodsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> billId = const Value.absent(),
                Value<int> segmentIndex = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<int> taxYearEnd = const Value.absent(),
                Value<int> days = const Value.absent(),
                Value<double> peakAmount = const Value.absent(),
                Value<double> offPeakAmount = const Value.absent(),
                Value<double> shoulderAmount = const Value.absent(),
                Value<double> dailySupplyAmount = const Value.absent(),
                Value<double> solarExportAmount = const Value.absent(),
                Value<double> billReliefAmount = const Value.absent(),
                Value<double> creditNonBillableAmount = const Value.absent(),
                Value<double> reversedChargeAmount = const Value.absent(),
                Value<double?> peakKwh = const Value.absent(),
                Value<double?> offPeakKwh = const Value.absent(),
                Value<double?> shoulderKwh = const Value.absent(),
                Value<double?> solarExportKwh = const Value.absent(),
              }) => ElectricityBillPeriodsCompanion(
                id: id,
                billId: billId,
                segmentIndex: segmentIndex,
                startDate: startDate,
                endDate: endDate,
                taxYearEnd: taxYearEnd,
                days: days,
                peakAmount: peakAmount,
                offPeakAmount: offPeakAmount,
                shoulderAmount: shoulderAmount,
                dailySupplyAmount: dailySupplyAmount,
                solarExportAmount: solarExportAmount,
                billReliefAmount: billReliefAmount,
                creditNonBillableAmount: creditNonBillableAmount,
                reversedChargeAmount: reversedChargeAmount,
                peakKwh: peakKwh,
                offPeakKwh: offPeakKwh,
                shoulderKwh: shoulderKwh,
                solarExportKwh: solarExportKwh,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int billId,
                Value<int> segmentIndex = const Value.absent(),
                required DateTime startDate,
                required DateTime endDate,
                required int taxYearEnd,
                required int days,
                Value<double> peakAmount = const Value.absent(),
                Value<double> offPeakAmount = const Value.absent(),
                Value<double> shoulderAmount = const Value.absent(),
                Value<double> dailySupplyAmount = const Value.absent(),
                Value<double> solarExportAmount = const Value.absent(),
                Value<double> billReliefAmount = const Value.absent(),
                Value<double> creditNonBillableAmount = const Value.absent(),
                Value<double> reversedChargeAmount = const Value.absent(),
                Value<double?> peakKwh = const Value.absent(),
                Value<double?> offPeakKwh = const Value.absent(),
                Value<double?> shoulderKwh = const Value.absent(),
                Value<double?> solarExportKwh = const Value.absent(),
              }) => ElectricityBillPeriodsCompanion.insert(
                id: id,
                billId: billId,
                segmentIndex: segmentIndex,
                startDate: startDate,
                endDate: endDate,
                taxYearEnd: taxYearEnd,
                days: days,
                peakAmount: peakAmount,
                offPeakAmount: offPeakAmount,
                shoulderAmount: shoulderAmount,
                dailySupplyAmount: dailySupplyAmount,
                solarExportAmount: solarExportAmount,
                billReliefAmount: billReliefAmount,
                creditNonBillableAmount: creditNonBillableAmount,
                reversedChargeAmount: reversedChargeAmount,
                peakKwh: peakKwh,
                offPeakKwh: offPeakKwh,
                shoulderKwh: shoulderKwh,
                solarExportKwh: solarExportKwh,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ElectricityBillPeriodsTable,
                    ElectricityBillPeriodRow
                  >(table),
                  $$ElectricityBillPeriodsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({billId = false}) {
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
                    if (billId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.billId,
                        referencedTable: $$ElectricityBillPeriodsTableReferences
                            ._billIdTable(db),
                        referencedColumn:
                            $$ElectricityBillPeriodsTableReferences
                                ._billIdTable(db)
                                .id,
                      ) as T;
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

typedef $$ElectricityBillPeriodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ElectricityBillPeriodsTable,
      ElectricityBillPeriodRow,
      $$ElectricityBillPeriodsTableFilterComposer,
      $$ElectricityBillPeriodsTableOrderingComposer,
      $$ElectricityBillPeriodsTableAnnotationComposer,
      $$ElectricityBillPeriodsTableCreateCompanionBuilder,
      $$ElectricityBillPeriodsTableUpdateCompanionBuilder,
      (ElectricityBillPeriodRow, $$ElectricityBillPeriodsTableReferences),
      ElectricityBillPeriodRow,
      PrefetchHooks Function({bool billId})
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
  $$AbsLifeTablesTableTableManager get absLifeTables =>
      $$AbsLifeTablesTableTableManager(_db, _db.absLifeTables);
  $$LongevityAssessmentsTableTableManager get longevityAssessments =>
      $$LongevityAssessmentsTableTableManager(_db, _db.longevityAssessments);
  $$LongevityFactorInputsTableTableManager get longevityFactorInputs =>
      $$LongevityFactorInputsTableTableManager(_db, _db.longevityFactorInputs);
  $$AccountsTableTableManager get accounts =>
      $$AccountsTableTableManager(_db, _db.accounts);
  $$SuppliersTableTableManager get suppliers =>
      $$SuppliersTableTableManager(_db, _db.suppliers);
  $$ProvidersTableTableManager get providers =>
      $$ProvidersTableTableManager(_db, _db.providers);
  $$ServicesTableTableManager get services =>
      $$ServicesTableTableManager(_db, _db.services);
  $$ProcessingPeriodsTableTableManager get processingPeriods =>
      $$ProcessingPeriodsTableTableManager(_db, _db.processingPeriods);
  $$DropTransactionRulesTableTableManager get dropTransactionRules =>
      $$DropTransactionRulesTableTableManager(_db, _db.dropTransactionRules);
  $$TransactionMappingRulesTableTableManager get transactionMappingRules =>
      $$TransactionMappingRulesTableTableManager(
        _db,
        _db.transactionMappingRules,
      );
  $$TransactionSplitRulesTableTableManager get transactionSplitRules =>
      $$TransactionSplitRulesTableTableManager(_db, _db.transactionSplitRules);
  $$TransactionSplitLinesTableTableManager get transactionSplitLines =>
      $$TransactionSplitLinesTableTableManager(_db, _db.transactionSplitLines);
  $$StagedRawTransactionsTableTableManager get stagedRawTransactions =>
      $$StagedRawTransactionsTableTableManager(_db, _db.stagedRawTransactions);
  $$StagedTransactionsTableTableManager get stagedTransactions =>
      $$StagedTransactionsTableTableManager(_db, _db.stagedTransactions);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$ElectricityBillsTableTableManager get electricityBills =>
      $$ElectricityBillsTableTableManager(_db, _db.electricityBills);
  $$ElectricityBillPeriodsTableTableManager get electricityBillPeriods =>
      $$ElectricityBillPeriodsTableTableManager(
        _db,
        _db.electricityBillPeriods,
      );
}
