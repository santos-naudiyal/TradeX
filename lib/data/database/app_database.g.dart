// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $WatchlistsTable extends Watchlists
    with TableInfo<$WatchlistsTable, Watchlist> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WatchlistsTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 64,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'watchlists';
  @override
  VerificationContext validateIntegrity(
    Insertable<Watchlist> instance, {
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
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Watchlist map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Watchlist(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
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
  $WatchlistsTable createAlias(String alias) {
    return $WatchlistsTable(attachedDatabase, alias);
  }
}

class Watchlist extends DataClass implements Insertable<Watchlist> {
  final int id;
  final String name;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Watchlist({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  WatchlistsCompanion toCompanion(bool nullToAbsent) {
    return WatchlistsCompanion(
      id: Value(id),
      name: Value(name),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Watchlist.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Watchlist(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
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
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Watchlist copyWith({
    int? id,
    String? name,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Watchlist(
    id: id ?? this.id,
    name: name ?? this.name,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Watchlist copyWithCompanion(WatchlistsCompanion data) {
    return Watchlist(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Watchlist(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Watchlist &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WatchlistsCompanion extends UpdateCompanion<Watchlist> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const WatchlistsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  WatchlistsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Watchlist> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  WatchlistsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return WatchlistsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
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
    return (StringBuffer('WatchlistsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $WatchlistStocksTable extends WatchlistStocks
    with TableInfo<$WatchlistStocksTable, WatchlistStock> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WatchlistStocksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _watchlistIdMeta = const VerificationMeta(
    'watchlistId',
  );
  @override
  late final GeneratedColumn<int> watchlistId = GeneratedColumn<int>(
    'watchlist_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES watchlists (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _symbolMeta = const VerificationMeta('symbol');
  @override
  late final GeneratedColumn<String> symbol = GeneratedColumn<String>(
    'symbol',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, watchlistId, symbol, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'watchlist_stocks';
  @override
  VerificationContext validateIntegrity(
    Insertable<WatchlistStock> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('watchlist_id')) {
      context.handle(
        _watchlistIdMeta,
        watchlistId.isAcceptableOrUnknown(
          data['watchlist_id']!,
          _watchlistIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_watchlistIdMeta);
    }
    if (data.containsKey('symbol')) {
      context.handle(
        _symbolMeta,
        symbol.isAcceptableOrUnknown(data['symbol']!, _symbolMeta),
      );
    } else if (isInserting) {
      context.missing(_symbolMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {watchlistId, symbol},
  ];
  @override
  WatchlistStock map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WatchlistStock(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      watchlistId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}watchlist_id'],
      )!,
      symbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symbol'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $WatchlistStocksTable createAlias(String alias) {
    return $WatchlistStocksTable(attachedDatabase, alias);
  }
}

class WatchlistStock extends DataClass implements Insertable<WatchlistStock> {
  final int id;
  final int watchlistId;
  final String symbol;
  final int sortOrder;
  const WatchlistStock({
    required this.id,
    required this.watchlistId,
    required this.symbol,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['watchlist_id'] = Variable<int>(watchlistId);
    map['symbol'] = Variable<String>(symbol);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  WatchlistStocksCompanion toCompanion(bool nullToAbsent) {
    return WatchlistStocksCompanion(
      id: Value(id),
      watchlistId: Value(watchlistId),
      symbol: Value(symbol),
      sortOrder: Value(sortOrder),
    );
  }

  factory WatchlistStock.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WatchlistStock(
      id: serializer.fromJson<int>(json['id']),
      watchlistId: serializer.fromJson<int>(json['watchlistId']),
      symbol: serializer.fromJson<String>(json['symbol']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'watchlistId': serializer.toJson<int>(watchlistId),
      'symbol': serializer.toJson<String>(symbol),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  WatchlistStock copyWith({
    int? id,
    int? watchlistId,
    String? symbol,
    int? sortOrder,
  }) => WatchlistStock(
    id: id ?? this.id,
    watchlistId: watchlistId ?? this.watchlistId,
    symbol: symbol ?? this.symbol,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  WatchlistStock copyWithCompanion(WatchlistStocksCompanion data) {
    return WatchlistStock(
      id: data.id.present ? data.id.value : this.id,
      watchlistId: data.watchlistId.present
          ? data.watchlistId.value
          : this.watchlistId,
      symbol: data.symbol.present ? data.symbol.value : this.symbol,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WatchlistStock(')
          ..write('id: $id, ')
          ..write('watchlistId: $watchlistId, ')
          ..write('symbol: $symbol, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, watchlistId, symbol, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WatchlistStock &&
          other.id == this.id &&
          other.watchlistId == this.watchlistId &&
          other.symbol == this.symbol &&
          other.sortOrder == this.sortOrder);
}

class WatchlistStocksCompanion extends UpdateCompanion<WatchlistStock> {
  final Value<int> id;
  final Value<int> watchlistId;
  final Value<String> symbol;
  final Value<int> sortOrder;
  const WatchlistStocksCompanion({
    this.id = const Value.absent(),
    this.watchlistId = const Value.absent(),
    this.symbol = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  WatchlistStocksCompanion.insert({
    this.id = const Value.absent(),
    required int watchlistId,
    required String symbol,
    required int sortOrder,
  }) : watchlistId = Value(watchlistId),
       symbol = Value(symbol),
       sortOrder = Value(sortOrder);
  static Insertable<WatchlistStock> custom({
    Expression<int>? id,
    Expression<int>? watchlistId,
    Expression<String>? symbol,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (watchlistId != null) 'watchlist_id': watchlistId,
      if (symbol != null) 'symbol': symbol,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  WatchlistStocksCompanion copyWith({
    Value<int>? id,
    Value<int>? watchlistId,
    Value<String>? symbol,
    Value<int>? sortOrder,
  }) {
    return WatchlistStocksCompanion(
      id: id ?? this.id,
      watchlistId: watchlistId ?? this.watchlistId,
      symbol: symbol ?? this.symbol,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (watchlistId.present) {
      map['watchlist_id'] = Variable<int>(watchlistId.value);
    }
    if (symbol.present) {
      map['symbol'] = Variable<String>(symbol.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WatchlistStocksCompanion(')
          ..write('id: $id, ')
          ..write('watchlistId: $watchlistId, ')
          ..write('symbol: $symbol, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $WalletTable extends Wallet with TableInfo<$WalletTable, WalletData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WalletTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _balancePaiseMeta = const VerificationMeta(
    'balancePaise',
  );
  @override
  late final GeneratedColumn<int> balancePaise = GeneratedColumn<int>(
    'balance_paise',
    aliasedName,
    false,
    check: () => ComparableExpr(balancePaise).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, balancePaise];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wallet';
  @override
  VerificationContext validateIntegrity(
    Insertable<WalletData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('balance_paise')) {
      context.handle(
        _balancePaiseMeta,
        balancePaise.isAcceptableOrUnknown(
          data['balance_paise']!,
          _balancePaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_balancePaiseMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WalletData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WalletData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      balancePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}balance_paise'],
      )!,
    );
  }

  @override
  $WalletTable createAlias(String alias) {
    return $WalletTable(attachedDatabase, alias);
  }
}

class WalletData extends DataClass implements Insertable<WalletData> {
  final int id;
  final int balancePaise;
  const WalletData({required this.id, required this.balancePaise});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['balance_paise'] = Variable<int>(balancePaise);
    return map;
  }

  WalletCompanion toCompanion(bool nullToAbsent) {
    return WalletCompanion(id: Value(id), balancePaise: Value(balancePaise));
  }

  factory WalletData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WalletData(
      id: serializer.fromJson<int>(json['id']),
      balancePaise: serializer.fromJson<int>(json['balancePaise']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'balancePaise': serializer.toJson<int>(balancePaise),
    };
  }

  WalletData copyWith({int? id, int? balancePaise}) => WalletData(
    id: id ?? this.id,
    balancePaise: balancePaise ?? this.balancePaise,
  );
  WalletData copyWithCompanion(WalletCompanion data) {
    return WalletData(
      id: data.id.present ? data.id.value : this.id,
      balancePaise: data.balancePaise.present
          ? data.balancePaise.value
          : this.balancePaise,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WalletData(')
          ..write('id: $id, ')
          ..write('balancePaise: $balancePaise')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, balancePaise);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WalletData &&
          other.id == this.id &&
          other.balancePaise == this.balancePaise);
}

class WalletCompanion extends UpdateCompanion<WalletData> {
  final Value<int> id;
  final Value<int> balancePaise;
  const WalletCompanion({
    this.id = const Value.absent(),
    this.balancePaise = const Value.absent(),
  });
  WalletCompanion.insert({
    this.id = const Value.absent(),
    required int balancePaise,
  }) : balancePaise = Value(balancePaise);
  static Insertable<WalletData> custom({
    Expression<int>? id,
    Expression<int>? balancePaise,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (balancePaise != null) 'balance_paise': balancePaise,
    });
  }

  WalletCompanion copyWith({Value<int>? id, Value<int>? balancePaise}) {
    return WalletCompanion(
      id: id ?? this.id,
      balancePaise: balancePaise ?? this.balancePaise,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (balancePaise.present) {
      map['balance_paise'] = Variable<int>(balancePaise.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WalletCompanion(')
          ..write('id: $id, ')
          ..write('balancePaise: $balancePaise')
          ..write(')'))
        .toString();
  }
}

class $HoldingsTable extends Holdings with TableInfo<$HoldingsTable, Holding> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HoldingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _symbolMeta = const VerificationMeta('symbol');
  @override
  late final GeneratedColumn<String> symbol = GeneratedColumn<String>(
    'symbol',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    check: () => ComparableExpr(quantity).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _averageCostPaiseMeta = const VerificationMeta(
    'averageCostPaise',
  );
  @override
  late final GeneratedColumn<int> averageCostPaise = GeneratedColumn<int>(
    'average_cost_paise',
    aliasedName,
    false,
    check: () => ComparableExpr(averageCostPaise).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [symbol, quantity, averageCostPaise];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'holdings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Holding> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('symbol')) {
      context.handle(
        _symbolMeta,
        symbol.isAcceptableOrUnknown(data['symbol']!, _symbolMeta),
      );
    } else if (isInserting) {
      context.missing(_symbolMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('average_cost_paise')) {
      context.handle(
        _averageCostPaiseMeta,
        averageCostPaise.isAcceptableOrUnknown(
          data['average_cost_paise']!,
          _averageCostPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_averageCostPaiseMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {symbol};
  @override
  Holding map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Holding(
      symbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symbol'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      averageCostPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}average_cost_paise'],
      )!,
    );
  }

  @override
  $HoldingsTable createAlias(String alias) {
    return $HoldingsTable(attachedDatabase, alias);
  }
}

class Holding extends DataClass implements Insertable<Holding> {
  final String symbol;
  final int quantity;
  final int averageCostPaise;
  const Holding({
    required this.symbol,
    required this.quantity,
    required this.averageCostPaise,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['symbol'] = Variable<String>(symbol);
    map['quantity'] = Variable<int>(quantity);
    map['average_cost_paise'] = Variable<int>(averageCostPaise);
    return map;
  }

  HoldingsCompanion toCompanion(bool nullToAbsent) {
    return HoldingsCompanion(
      symbol: Value(symbol),
      quantity: Value(quantity),
      averageCostPaise: Value(averageCostPaise),
    );
  }

  factory Holding.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Holding(
      symbol: serializer.fromJson<String>(json['symbol']),
      quantity: serializer.fromJson<int>(json['quantity']),
      averageCostPaise: serializer.fromJson<int>(json['averageCostPaise']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'symbol': serializer.toJson<String>(symbol),
      'quantity': serializer.toJson<int>(quantity),
      'averageCostPaise': serializer.toJson<int>(averageCostPaise),
    };
  }

  Holding copyWith({String? symbol, int? quantity, int? averageCostPaise}) =>
      Holding(
        symbol: symbol ?? this.symbol,
        quantity: quantity ?? this.quantity,
        averageCostPaise: averageCostPaise ?? this.averageCostPaise,
      );
  Holding copyWithCompanion(HoldingsCompanion data) {
    return Holding(
      symbol: data.symbol.present ? data.symbol.value : this.symbol,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      averageCostPaise: data.averageCostPaise.present
          ? data.averageCostPaise.value
          : this.averageCostPaise,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Holding(')
          ..write('symbol: $symbol, ')
          ..write('quantity: $quantity, ')
          ..write('averageCostPaise: $averageCostPaise')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(symbol, quantity, averageCostPaise);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Holding &&
          other.symbol == this.symbol &&
          other.quantity == this.quantity &&
          other.averageCostPaise == this.averageCostPaise);
}

class HoldingsCompanion extends UpdateCompanion<Holding> {
  final Value<String> symbol;
  final Value<int> quantity;
  final Value<int> averageCostPaise;
  final Value<int> rowid;
  const HoldingsCompanion({
    this.symbol = const Value.absent(),
    this.quantity = const Value.absent(),
    this.averageCostPaise = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HoldingsCompanion.insert({
    required String symbol,
    required int quantity,
    required int averageCostPaise,
    this.rowid = const Value.absent(),
  }) : symbol = Value(symbol),
       quantity = Value(quantity),
       averageCostPaise = Value(averageCostPaise);
  static Insertable<Holding> custom({
    Expression<String>? symbol,
    Expression<int>? quantity,
    Expression<int>? averageCostPaise,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (symbol != null) 'symbol': symbol,
      if (quantity != null) 'quantity': quantity,
      if (averageCostPaise != null) 'average_cost_paise': averageCostPaise,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HoldingsCompanion copyWith({
    Value<String>? symbol,
    Value<int>? quantity,
    Value<int>? averageCostPaise,
    Value<int>? rowid,
  }) {
    return HoldingsCompanion(
      symbol: symbol ?? this.symbol,
      quantity: quantity ?? this.quantity,
      averageCostPaise: averageCostPaise ?? this.averageCostPaise,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (symbol.present) {
      map['symbol'] = Variable<String>(symbol.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (averageCostPaise.present) {
      map['average_cost_paise'] = Variable<int>(averageCostPaise.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HoldingsCompanion(')
          ..write('symbol: $symbol, ')
          ..write('quantity: $quantity, ')
          ..write('averageCostPaise: $averageCostPaise, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OrdersTable extends Orders with TableInfo<$OrdersTable, Order> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrdersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 40,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _symbolMeta = const VerificationMeta('symbol');
  @override
  late final GeneratedColumn<String> symbol = GeneratedColumn<String>(
    'symbol',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sideMeta = const VerificationMeta('side');
  @override
  late final GeneratedColumn<String> side = GeneratedColumn<String>(
    'side',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 4,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    check: () => ComparableExpr(quantity).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _executionPricePaiseMeta =
      const VerificationMeta('executionPricePaise');
  @override
  late final GeneratedColumn<int> executionPricePaise = GeneratedColumn<int>(
    'execution_price_paise',
    aliasedName,
    false,
    check: () => ComparableExpr(executionPricePaise).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalValuePaiseMeta = const VerificationMeta(
    'totalValuePaise',
  );
  @override
  late final GeneratedColumn<int> totalValuePaise = GeneratedColumn<int>(
    'total_value_paise',
    aliasedName,
    false,
    check: () => ComparableExpr(totalValuePaise).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    reference,
    symbol,
    side,
    quantity,
    executionPricePaise,
    totalValuePaise,
    timestamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<Order> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    } else if (isInserting) {
      context.missing(_referenceMeta);
    }
    if (data.containsKey('symbol')) {
      context.handle(
        _symbolMeta,
        symbol.isAcceptableOrUnknown(data['symbol']!, _symbolMeta),
      );
    } else if (isInserting) {
      context.missing(_symbolMeta);
    }
    if (data.containsKey('side')) {
      context.handle(
        _sideMeta,
        side.isAcceptableOrUnknown(data['side']!, _sideMeta),
      );
    } else if (isInserting) {
      context.missing(_sideMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('execution_price_paise')) {
      context.handle(
        _executionPricePaiseMeta,
        executionPricePaise.isAcceptableOrUnknown(
          data['execution_price_paise']!,
          _executionPricePaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_executionPricePaiseMeta);
    }
    if (data.containsKey('total_value_paise')) {
      context.handle(
        _totalValuePaiseMeta,
        totalValuePaise.isAcceptableOrUnknown(
          data['total_value_paise']!,
          _totalValuePaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalValuePaiseMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Order map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Order(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      )!,
      symbol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symbol'],
      )!,
      side: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}side'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      executionPricePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}execution_price_paise'],
      )!,
      totalValuePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_value_paise'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
    );
  }

  @override
  $OrdersTable createAlias(String alias) {
    return $OrdersTable(attachedDatabase, alias);
  }
}

class Order extends DataClass implements Insertable<Order> {
  final int id;
  final String reference;
  final String symbol;
  final String side;
  final int quantity;
  final int executionPricePaise;
  final int totalValuePaise;
  final DateTime timestamp;
  const Order({
    required this.id,
    required this.reference,
    required this.symbol,
    required this.side,
    required this.quantity,
    required this.executionPricePaise,
    required this.totalValuePaise,
    required this.timestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['reference'] = Variable<String>(reference);
    map['symbol'] = Variable<String>(symbol);
    map['side'] = Variable<String>(side);
    map['quantity'] = Variable<int>(quantity);
    map['execution_price_paise'] = Variable<int>(executionPricePaise);
    map['total_value_paise'] = Variable<int>(totalValuePaise);
    map['timestamp'] = Variable<DateTime>(timestamp);
    return map;
  }

  OrdersCompanion toCompanion(bool nullToAbsent) {
    return OrdersCompanion(
      id: Value(id),
      reference: Value(reference),
      symbol: Value(symbol),
      side: Value(side),
      quantity: Value(quantity),
      executionPricePaise: Value(executionPricePaise),
      totalValuePaise: Value(totalValuePaise),
      timestamp: Value(timestamp),
    );
  }

  factory Order.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Order(
      id: serializer.fromJson<int>(json['id']),
      reference: serializer.fromJson<String>(json['reference']),
      symbol: serializer.fromJson<String>(json['symbol']),
      side: serializer.fromJson<String>(json['side']),
      quantity: serializer.fromJson<int>(json['quantity']),
      executionPricePaise: serializer.fromJson<int>(
        json['executionPricePaise'],
      ),
      totalValuePaise: serializer.fromJson<int>(json['totalValuePaise']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'reference': serializer.toJson<String>(reference),
      'symbol': serializer.toJson<String>(symbol),
      'side': serializer.toJson<String>(side),
      'quantity': serializer.toJson<int>(quantity),
      'executionPricePaise': serializer.toJson<int>(executionPricePaise),
      'totalValuePaise': serializer.toJson<int>(totalValuePaise),
      'timestamp': serializer.toJson<DateTime>(timestamp),
    };
  }

  Order copyWith({
    int? id,
    String? reference,
    String? symbol,
    String? side,
    int? quantity,
    int? executionPricePaise,
    int? totalValuePaise,
    DateTime? timestamp,
  }) => Order(
    id: id ?? this.id,
    reference: reference ?? this.reference,
    symbol: symbol ?? this.symbol,
    side: side ?? this.side,
    quantity: quantity ?? this.quantity,
    executionPricePaise: executionPricePaise ?? this.executionPricePaise,
    totalValuePaise: totalValuePaise ?? this.totalValuePaise,
    timestamp: timestamp ?? this.timestamp,
  );
  Order copyWithCompanion(OrdersCompanion data) {
    return Order(
      id: data.id.present ? data.id.value : this.id,
      reference: data.reference.present ? data.reference.value : this.reference,
      symbol: data.symbol.present ? data.symbol.value : this.symbol,
      side: data.side.present ? data.side.value : this.side,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      executionPricePaise: data.executionPricePaise.present
          ? data.executionPricePaise.value
          : this.executionPricePaise,
      totalValuePaise: data.totalValuePaise.present
          ? data.totalValuePaise.value
          : this.totalValuePaise,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Order(')
          ..write('id: $id, ')
          ..write('reference: $reference, ')
          ..write('symbol: $symbol, ')
          ..write('side: $side, ')
          ..write('quantity: $quantity, ')
          ..write('executionPricePaise: $executionPricePaise, ')
          ..write('totalValuePaise: $totalValuePaise, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    reference,
    symbol,
    side,
    quantity,
    executionPricePaise,
    totalValuePaise,
    timestamp,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Order &&
          other.id == this.id &&
          other.reference == this.reference &&
          other.symbol == this.symbol &&
          other.side == this.side &&
          other.quantity == this.quantity &&
          other.executionPricePaise == this.executionPricePaise &&
          other.totalValuePaise == this.totalValuePaise &&
          other.timestamp == this.timestamp);
}

class OrdersCompanion extends UpdateCompanion<Order> {
  final Value<int> id;
  final Value<String> reference;
  final Value<String> symbol;
  final Value<String> side;
  final Value<int> quantity;
  final Value<int> executionPricePaise;
  final Value<int> totalValuePaise;
  final Value<DateTime> timestamp;
  const OrdersCompanion({
    this.id = const Value.absent(),
    this.reference = const Value.absent(),
    this.symbol = const Value.absent(),
    this.side = const Value.absent(),
    this.quantity = const Value.absent(),
    this.executionPricePaise = const Value.absent(),
    this.totalValuePaise = const Value.absent(),
    this.timestamp = const Value.absent(),
  });
  OrdersCompanion.insert({
    this.id = const Value.absent(),
    required String reference,
    required String symbol,
    required String side,
    required int quantity,
    required int executionPricePaise,
    required int totalValuePaise,
    required DateTime timestamp,
  }) : reference = Value(reference),
       symbol = Value(symbol),
       side = Value(side),
       quantity = Value(quantity),
       executionPricePaise = Value(executionPricePaise),
       totalValuePaise = Value(totalValuePaise),
       timestamp = Value(timestamp);
  static Insertable<Order> custom({
    Expression<int>? id,
    Expression<String>? reference,
    Expression<String>? symbol,
    Expression<String>? side,
    Expression<int>? quantity,
    Expression<int>? executionPricePaise,
    Expression<int>? totalValuePaise,
    Expression<DateTime>? timestamp,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reference != null) 'reference': reference,
      if (symbol != null) 'symbol': symbol,
      if (side != null) 'side': side,
      if (quantity != null) 'quantity': quantity,
      if (executionPricePaise != null)
        'execution_price_paise': executionPricePaise,
      if (totalValuePaise != null) 'total_value_paise': totalValuePaise,
      if (timestamp != null) 'timestamp': timestamp,
    });
  }

  OrdersCompanion copyWith({
    Value<int>? id,
    Value<String>? reference,
    Value<String>? symbol,
    Value<String>? side,
    Value<int>? quantity,
    Value<int>? executionPricePaise,
    Value<int>? totalValuePaise,
    Value<DateTime>? timestamp,
  }) {
    return OrdersCompanion(
      id: id ?? this.id,
      reference: reference ?? this.reference,
      symbol: symbol ?? this.symbol,
      side: side ?? this.side,
      quantity: quantity ?? this.quantity,
      executionPricePaise: executionPricePaise ?? this.executionPricePaise,
      totalValuePaise: totalValuePaise ?? this.totalValuePaise,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (symbol.present) {
      map['symbol'] = Variable<String>(symbol.value);
    }
    if (side.present) {
      map['side'] = Variable<String>(side.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (executionPricePaise.present) {
      map['execution_price_paise'] = Variable<int>(executionPricePaise.value);
    }
    if (totalValuePaise.present) {
      map['total_value_paise'] = Variable<int>(totalValuePaise.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrdersCompanion(')
          ..write('id: $id, ')
          ..write('reference: $reference, ')
          ..write('symbol: $symbol, ')
          ..write('side: $side, ')
          ..write('quantity: $quantity, ')
          ..write('executionPricePaise: $executionPricePaise, ')
          ..write('totalValuePaise: $totalValuePaise, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $WatchlistsTable watchlists = $WatchlistsTable(this);
  late final $WatchlistStocksTable watchlistStocks = $WatchlistStocksTable(
    this,
  );
  late final $WalletTable wallet = $WalletTable(this);
  late final $HoldingsTable holdings = $HoldingsTable(this);
  late final $OrdersTable orders = $OrdersTable(this);
  late final Index idxWatchlistStocksWatchlistId = Index(
    'idx_watchlist_stocks_watchlist_id',
    'CREATE INDEX idx_watchlist_stocks_watchlist_id ON watchlist_stocks (watchlist_id)',
  );
  late final Index idxOrdersTimestamp = Index(
    'idx_orders_timestamp',
    'CREATE INDEX idx_orders_timestamp ON orders (timestamp)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    watchlists,
    watchlistStocks,
    wallet,
    holdings,
    orders,
    idxWatchlistStocksWatchlistId,
    idxOrdersTimestamp,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'watchlists',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('watchlist_stocks', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$WatchlistsTableCreateCompanionBuilder =
    WatchlistsCompanion Function({
      Value<int> id,
      required String name,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$WatchlistsTableUpdateCompanionBuilder =
    WatchlistsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$WatchlistsTableReferences
    extends BaseReferences<_$AppDatabase, $WatchlistsTable, Watchlist> {
  $$WatchlistsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$WatchlistStocksTable, List<WatchlistStock>>
  _watchlistStocksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.watchlistStocks,
    aliasName: $_aliasNameGenerator(
      db.watchlists.id,
      db.watchlistStocks.watchlistId,
    ),
  );

  $$WatchlistStocksTableProcessedTableManager get watchlistStocksRefs {
    final manager = $$WatchlistStocksTableTableManager(
      $_db,
      $_db.watchlistStocks,
    ).filter((f) => f.watchlistId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _watchlistStocksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WatchlistsTableFilterComposer
    extends Composer<_$AppDatabase, $WatchlistsTable> {
  $$WatchlistsTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> watchlistStocksRefs(
    Expression<bool> Function($$WatchlistStocksTableFilterComposer f) f,
  ) {
    final $$WatchlistStocksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.watchlistStocks,
      getReferencedColumn: (t) => t.watchlistId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchlistStocksTableFilterComposer(
            $db: $db,
            $table: $db.watchlistStocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WatchlistsTableOrderingComposer
    extends Composer<_$AppDatabase, $WatchlistsTable> {
  $$WatchlistsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WatchlistsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WatchlistsTable> {
  $$WatchlistsTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> watchlistStocksRefs<T extends Object>(
    Expression<T> Function($$WatchlistStocksTableAnnotationComposer a) f,
  ) {
    final $$WatchlistStocksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.watchlistStocks,
      getReferencedColumn: (t) => t.watchlistId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchlistStocksTableAnnotationComposer(
            $db: $db,
            $table: $db.watchlistStocks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WatchlistsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WatchlistsTable,
          Watchlist,
          $$WatchlistsTableFilterComposer,
          $$WatchlistsTableOrderingComposer,
          $$WatchlistsTableAnnotationComposer,
          $$WatchlistsTableCreateCompanionBuilder,
          $$WatchlistsTableUpdateCompanionBuilder,
          (Watchlist, $$WatchlistsTableReferences),
          Watchlist,
          PrefetchHooks Function({bool watchlistStocksRefs})
        > {
  $$WatchlistsTableTableManager(_$AppDatabase db, $WatchlistsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WatchlistsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WatchlistsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WatchlistsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => WatchlistsCompanion(
                id: id,
                name: name,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => WatchlistsCompanion.insert(
                id: id,
                name: name,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WatchlistsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({watchlistStocksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (watchlistStocksRefs) db.watchlistStocks,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (watchlistStocksRefs)
                    await $_getPrefetchedData<
                      Watchlist,
                      $WatchlistsTable,
                      WatchlistStock
                    >(
                      currentTable: table,
                      referencedTable: $$WatchlistsTableReferences
                          ._watchlistStocksRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$WatchlistsTableReferences(
                            db,
                            table,
                            p0,
                          ).watchlistStocksRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.watchlistId == item.id,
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

typedef $$WatchlistsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WatchlistsTable,
      Watchlist,
      $$WatchlistsTableFilterComposer,
      $$WatchlistsTableOrderingComposer,
      $$WatchlistsTableAnnotationComposer,
      $$WatchlistsTableCreateCompanionBuilder,
      $$WatchlistsTableUpdateCompanionBuilder,
      (Watchlist, $$WatchlistsTableReferences),
      Watchlist,
      PrefetchHooks Function({bool watchlistStocksRefs})
    >;
typedef $$WatchlistStocksTableCreateCompanionBuilder =
    WatchlistStocksCompanion Function({
      Value<int> id,
      required int watchlistId,
      required String symbol,
      required int sortOrder,
    });
typedef $$WatchlistStocksTableUpdateCompanionBuilder =
    WatchlistStocksCompanion Function({
      Value<int> id,
      Value<int> watchlistId,
      Value<String> symbol,
      Value<int> sortOrder,
    });

final class $$WatchlistStocksTableReferences
    extends
        BaseReferences<_$AppDatabase, $WatchlistStocksTable, WatchlistStock> {
  $$WatchlistStocksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $WatchlistsTable _watchlistIdTable(_$AppDatabase db) =>
      db.watchlists.createAlias(
        $_aliasNameGenerator(db.watchlistStocks.watchlistId, db.watchlists.id),
      );

  $$WatchlistsTableProcessedTableManager get watchlistId {
    final $_column = $_itemColumn<int>('watchlist_id')!;

    final manager = $$WatchlistsTableTableManager(
      $_db,
      $_db.watchlists,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_watchlistIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WatchlistStocksTableFilterComposer
    extends Composer<_$AppDatabase, $WatchlistStocksTable> {
  $$WatchlistStocksTableFilterComposer({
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

  ColumnFilters<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$WatchlistsTableFilterComposer get watchlistId {
    final $$WatchlistsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.watchlistId,
      referencedTable: $db.watchlists,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchlistsTableFilterComposer(
            $db: $db,
            $table: $db.watchlists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WatchlistStocksTableOrderingComposer
    extends Composer<_$AppDatabase, $WatchlistStocksTable> {
  $$WatchlistStocksTableOrderingComposer({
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

  ColumnOrderings<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$WatchlistsTableOrderingComposer get watchlistId {
    final $$WatchlistsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.watchlistId,
      referencedTable: $db.watchlists,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchlistsTableOrderingComposer(
            $db: $db,
            $table: $db.watchlists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WatchlistStocksTableAnnotationComposer
    extends Composer<_$AppDatabase, $WatchlistStocksTable> {
  $$WatchlistStocksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get symbol =>
      $composableBuilder(column: $table.symbol, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$WatchlistsTableAnnotationComposer get watchlistId {
    final $$WatchlistsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.watchlistId,
      referencedTable: $db.watchlists,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WatchlistsTableAnnotationComposer(
            $db: $db,
            $table: $db.watchlists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WatchlistStocksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WatchlistStocksTable,
          WatchlistStock,
          $$WatchlistStocksTableFilterComposer,
          $$WatchlistStocksTableOrderingComposer,
          $$WatchlistStocksTableAnnotationComposer,
          $$WatchlistStocksTableCreateCompanionBuilder,
          $$WatchlistStocksTableUpdateCompanionBuilder,
          (WatchlistStock, $$WatchlistStocksTableReferences),
          WatchlistStock,
          PrefetchHooks Function({bool watchlistId})
        > {
  $$WatchlistStocksTableTableManager(
    _$AppDatabase db,
    $WatchlistStocksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WatchlistStocksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WatchlistStocksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WatchlistStocksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> watchlistId = const Value.absent(),
                Value<String> symbol = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => WatchlistStocksCompanion(
                id: id,
                watchlistId: watchlistId,
                symbol: symbol,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int watchlistId,
                required String symbol,
                required int sortOrder,
              }) => WatchlistStocksCompanion.insert(
                id: id,
                watchlistId: watchlistId,
                symbol: symbol,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WatchlistStocksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({watchlistId = false}) {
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
                    if (watchlistId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.watchlistId,
                                referencedTable:
                                    $$WatchlistStocksTableReferences
                                        ._watchlistIdTable(db),
                                referencedColumn:
                                    $$WatchlistStocksTableReferences
                                        ._watchlistIdTable(db)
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

typedef $$WatchlistStocksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WatchlistStocksTable,
      WatchlistStock,
      $$WatchlistStocksTableFilterComposer,
      $$WatchlistStocksTableOrderingComposer,
      $$WatchlistStocksTableAnnotationComposer,
      $$WatchlistStocksTableCreateCompanionBuilder,
      $$WatchlistStocksTableUpdateCompanionBuilder,
      (WatchlistStock, $$WatchlistStocksTableReferences),
      WatchlistStock,
      PrefetchHooks Function({bool watchlistId})
    >;
typedef $$WalletTableCreateCompanionBuilder =
    WalletCompanion Function({Value<int> id, required int balancePaise});
typedef $$WalletTableUpdateCompanionBuilder =
    WalletCompanion Function({Value<int> id, Value<int> balancePaise});

class $$WalletTableFilterComposer
    extends Composer<_$AppDatabase, $WalletTable> {
  $$WalletTableFilterComposer({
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

  ColumnFilters<int> get balancePaise => $composableBuilder(
    column: $table.balancePaise,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WalletTableOrderingComposer
    extends Composer<_$AppDatabase, $WalletTable> {
  $$WalletTableOrderingComposer({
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

  ColumnOrderings<int> get balancePaise => $composableBuilder(
    column: $table.balancePaise,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WalletTableAnnotationComposer
    extends Composer<_$AppDatabase, $WalletTable> {
  $$WalletTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get balancePaise => $composableBuilder(
    column: $table.balancePaise,
    builder: (column) => column,
  );
}

class $$WalletTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WalletTable,
          WalletData,
          $$WalletTableFilterComposer,
          $$WalletTableOrderingComposer,
          $$WalletTableAnnotationComposer,
          $$WalletTableCreateCompanionBuilder,
          $$WalletTableUpdateCompanionBuilder,
          (WalletData, BaseReferences<_$AppDatabase, $WalletTable, WalletData>),
          WalletData,
          PrefetchHooks Function()
        > {
  $$WalletTableTableManager(_$AppDatabase db, $WalletTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WalletTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WalletTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WalletTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> balancePaise = const Value.absent(),
              }) => WalletCompanion(id: id, balancePaise: balancePaise),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int balancePaise,
              }) => WalletCompanion.insert(id: id, balancePaise: balancePaise),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WalletTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WalletTable,
      WalletData,
      $$WalletTableFilterComposer,
      $$WalletTableOrderingComposer,
      $$WalletTableAnnotationComposer,
      $$WalletTableCreateCompanionBuilder,
      $$WalletTableUpdateCompanionBuilder,
      (WalletData, BaseReferences<_$AppDatabase, $WalletTable, WalletData>),
      WalletData,
      PrefetchHooks Function()
    >;
typedef $$HoldingsTableCreateCompanionBuilder =
    HoldingsCompanion Function({
      required String symbol,
      required int quantity,
      required int averageCostPaise,
      Value<int> rowid,
    });
typedef $$HoldingsTableUpdateCompanionBuilder =
    HoldingsCompanion Function({
      Value<String> symbol,
      Value<int> quantity,
      Value<int> averageCostPaise,
      Value<int> rowid,
    });

class $$HoldingsTableFilterComposer
    extends Composer<_$AppDatabase, $HoldingsTable> {
  $$HoldingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get averageCostPaise => $composableBuilder(
    column: $table.averageCostPaise,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HoldingsTableOrderingComposer
    extends Composer<_$AppDatabase, $HoldingsTable> {
  $$HoldingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get averageCostPaise => $composableBuilder(
    column: $table.averageCostPaise,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HoldingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HoldingsTable> {
  $$HoldingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get symbol =>
      $composableBuilder(column: $table.symbol, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get averageCostPaise => $composableBuilder(
    column: $table.averageCostPaise,
    builder: (column) => column,
  );
}

class $$HoldingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HoldingsTable,
          Holding,
          $$HoldingsTableFilterComposer,
          $$HoldingsTableOrderingComposer,
          $$HoldingsTableAnnotationComposer,
          $$HoldingsTableCreateCompanionBuilder,
          $$HoldingsTableUpdateCompanionBuilder,
          (Holding, BaseReferences<_$AppDatabase, $HoldingsTable, Holding>),
          Holding,
          PrefetchHooks Function()
        > {
  $$HoldingsTableTableManager(_$AppDatabase db, $HoldingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HoldingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HoldingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HoldingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> symbol = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> averageCostPaise = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HoldingsCompanion(
                symbol: symbol,
                quantity: quantity,
                averageCostPaise: averageCostPaise,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String symbol,
                required int quantity,
                required int averageCostPaise,
                Value<int> rowid = const Value.absent(),
              }) => HoldingsCompanion.insert(
                symbol: symbol,
                quantity: quantity,
                averageCostPaise: averageCostPaise,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HoldingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HoldingsTable,
      Holding,
      $$HoldingsTableFilterComposer,
      $$HoldingsTableOrderingComposer,
      $$HoldingsTableAnnotationComposer,
      $$HoldingsTableCreateCompanionBuilder,
      $$HoldingsTableUpdateCompanionBuilder,
      (Holding, BaseReferences<_$AppDatabase, $HoldingsTable, Holding>),
      Holding,
      PrefetchHooks Function()
    >;
typedef $$OrdersTableCreateCompanionBuilder =
    OrdersCompanion Function({
      Value<int> id,
      required String reference,
      required String symbol,
      required String side,
      required int quantity,
      required int executionPricePaise,
      required int totalValuePaise,
      required DateTime timestamp,
    });
typedef $$OrdersTableUpdateCompanionBuilder =
    OrdersCompanion Function({
      Value<int> id,
      Value<String> reference,
      Value<String> symbol,
      Value<String> side,
      Value<int> quantity,
      Value<int> executionPricePaise,
      Value<int> totalValuePaise,
      Value<DateTime> timestamp,
    });

class $$OrdersTableFilterComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableFilterComposer({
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

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get executionPricePaise => $composableBuilder(
    column: $table.executionPricePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalValuePaise => $composableBuilder(
    column: $table.totalValuePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableOrderingComposer({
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

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symbol => $composableBuilder(
    column: $table.symbol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get executionPricePaise => $composableBuilder(
    column: $table.executionPricePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalValuePaise => $composableBuilder(
    column: $table.totalValuePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<String> get symbol =>
      $composableBuilder(column: $table.symbol, builder: (column) => column);

  GeneratedColumn<String> get side =>
      $composableBuilder(column: $table.side, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get executionPricePaise => $composableBuilder(
    column: $table.executionPricePaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalValuePaise => $composableBuilder(
    column: $table.totalValuePaise,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);
}

class $$OrdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrdersTable,
          Order,
          $$OrdersTableFilterComposer,
          $$OrdersTableOrderingComposer,
          $$OrdersTableAnnotationComposer,
          $$OrdersTableCreateCompanionBuilder,
          $$OrdersTableUpdateCompanionBuilder,
          (Order, BaseReferences<_$AppDatabase, $OrdersTable, Order>),
          Order,
          PrefetchHooks Function()
        > {
  $$OrdersTableTableManager(_$AppDatabase db, $OrdersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> reference = const Value.absent(),
                Value<String> symbol = const Value.absent(),
                Value<String> side = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> executionPricePaise = const Value.absent(),
                Value<int> totalValuePaise = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
              }) => OrdersCompanion(
                id: id,
                reference: reference,
                symbol: symbol,
                side: side,
                quantity: quantity,
                executionPricePaise: executionPricePaise,
                totalValuePaise: totalValuePaise,
                timestamp: timestamp,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String reference,
                required String symbol,
                required String side,
                required int quantity,
                required int executionPricePaise,
                required int totalValuePaise,
                required DateTime timestamp,
              }) => OrdersCompanion.insert(
                id: id,
                reference: reference,
                symbol: symbol,
                side: side,
                quantity: quantity,
                executionPricePaise: executionPricePaise,
                totalValuePaise: totalValuePaise,
                timestamp: timestamp,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrdersTable,
      Order,
      $$OrdersTableFilterComposer,
      $$OrdersTableOrderingComposer,
      $$OrdersTableAnnotationComposer,
      $$OrdersTableCreateCompanionBuilder,
      $$OrdersTableUpdateCompanionBuilder,
      (Order, BaseReferences<_$AppDatabase, $OrdersTable, Order>),
      Order,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$WatchlistsTableTableManager get watchlists =>
      $$WatchlistsTableTableManager(_db, _db.watchlists);
  $$WatchlistStocksTableTableManager get watchlistStocks =>
      $$WatchlistStocksTableTableManager(_db, _db.watchlistStocks);
  $$WalletTableTableManager get wallet =>
      $$WalletTableTableManager(_db, _db.wallet);
  $$HoldingsTableTableManager get holdings =>
      $$HoldingsTableTableManager(_db, _db.holdings);
  $$OrdersTableTableManager get orders =>
      $$OrdersTableTableManager(_db, _db.orders);
}
