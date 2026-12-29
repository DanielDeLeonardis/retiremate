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
}
