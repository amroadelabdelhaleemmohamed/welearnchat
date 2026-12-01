/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class AppSetting
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  AppSetting._({
    this.id,
    required this.key,
    required this.value,
    required this.updatedAt,
  });

  factory AppSetting({
    _is.UuidValue? id,
    required String key,
    required String value,
    required DateTime updatedAt,
  }) = _AppSettingImpl;

  factory AppSetting.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppSetting(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      key: jsonSerialization['key'] as String,
      value: jsonSerialization['value'] as String,
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = AppSettingTable();

  static const db = AppSettingRepository._();

  @override
  _is.UuidValue? id;

  String key;

  String value;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [AppSetting]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AppSetting copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? key,
    String? value,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppSetting',
      if (id != null) 'id': id?.toJson(),
      'key': key,
      'value': value,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppSetting',
      if (id != null) 'id': id?.toJson(),
      'key': key,
      'value': value,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static AppSettingInclude include() {
    return AppSettingInclude._();
  }

  static AppSettingIncludeList includeList({
    _is.WhereExpressionBuilder<AppSettingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppSettingTable>? orderBy,
    _is.OrderByListBuilder<AppSettingTable>? orderByList,
    AppSettingInclude? include,
  }) {
    return AppSettingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AppSetting.t),
      orderByList: orderByList?.call(AppSetting.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _AppSettingImpl extends AppSetting {
  _AppSettingImpl({
    _is.UuidValue? id,
    required String key,
    required String value,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         key: key,
         value: value,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AppSetting]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AppSetting copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? key,
    String? value,
    DateTime? updatedAt,
  }) {
    return AppSetting(
      id: id is _is.UndefinedSentinel ? this.id : id,
      key: key ?? this.key,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class AppSettingUpdateTable extends _is.UpdateTable<AppSettingTable> {
  AppSettingUpdateTable(super.table);

  _is.ColumnValue<String, String> key(String value) => _is.ColumnValue(
    table.key,
    value,
  );

  _is.ColumnValue<String, String> value(String value) => _is.ColumnValue(
    table.value,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class AppSettingTable extends _is.Table<_is.UuidValue?> {
  AppSettingTable({super.tableRelation}) : super(tableName: 'app_setting') {
    updateTable = AppSettingUpdateTable(this);
    key = _is.ColumnString(
      'key',
      this,
    );
    value = _is.ColumnString(
      'value',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final AppSettingUpdateTable updateTable;

  late final _is.ColumnString key;

  late final _is.ColumnString value;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    key,
    value,
    updatedAt,
  ];
}

class AppSettingInclude extends _is.IncludeObject {
  AppSettingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => AppSetting.t;
}

class AppSettingIncludeList extends _is.IncludeList {
  AppSettingIncludeList._({
    _is.WhereExpressionBuilder<AppSettingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AppSetting.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => AppSetting.t;
}

class AppSettingRepository {
  const AppSettingRepository._();

  /// Returns a list of [AppSetting]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<AppSetting>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppSettingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppSettingTable>? orderBy,
    _is.OrderByListBuilder<AppSettingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AppSetting>(
      where: where?.call(AppSetting.t),
      orderBy: orderBy?.call(AppSetting.t),
      orderByList: orderByList?.call(AppSetting.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AppSetting]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `AppSetting.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<AppSetting>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppSettingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppSettingTable>? orderBy,
    _is.OrderByListBuilder<AppSettingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AppSetting>(
      where: where?.call(AppSetting.t),
      orderBy: orderBy?.call(AppSetting.t),
      orderByList: orderByList?.call(AppSetting.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AppSetting] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<AppSetting?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppSettingTable>? where,
    int? offset,
    _is.OrderByBuilder<AppSettingTable>? orderBy,
    _is.OrderByListBuilder<AppSettingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AppSetting>(
      where: where?.call(AppSetting.t),
      orderBy: orderBy?.call(AppSetting.t),
      orderByList: orderByList?.call(AppSetting.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AppSetting] by its [id] or null if no such row exists.
  Future<AppSetting?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AppSetting>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AppSetting]s in the list and returns the inserted rows.
  ///
  /// The returned [AppSetting]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppSetting>> insert(
    _is.DatabaseSession session,
    List<AppSetting> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AppSetting>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AppSetting] and returns the inserted row.
  ///
  /// The returned [AppSetting] will have its `id` field set.
  Future<AppSetting> insertRow(
    _is.DatabaseSession session,
    AppSetting row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AppSetting>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AppSetting]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [AppSetting]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppSetting>> upsert(
    _is.DatabaseSession session,
    List<AppSetting> rows, {
    required _is.ColumnSelections<AppSettingTable> conflictColumns,
    _is.ColumnSelections<AppSettingTable>? updateColumns,
    _is.WhereExpressionBuilder<AppSettingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AppSetting>(
      rows,
      conflictColumns: conflictColumns(AppSetting.t),
      updateColumns: updateColumns?.call(AppSetting.t),
      updateWhere: updateWhere?.call(AppSetting.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AppSetting] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [AppSetting] will have its `id` field set.
  Future<AppSetting?> upsertRow(
    _is.DatabaseSession session,
    AppSetting row, {
    required _is.ColumnSelections<AppSettingTable> conflictColumns,
    _is.ColumnSelections<AppSettingTable>? updateColumns,
    _is.WhereExpressionBuilder<AppSettingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AppSetting>(
      row,
      conflictColumns: conflictColumns(AppSetting.t),
      updateColumns: updateColumns?.call(AppSetting.t),
      updateWhere: updateWhere?.call(AppSetting.t),
      transaction: transaction,
    );
  }

  /// Updates all [AppSetting]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppSetting>> update(
    _is.DatabaseSession session,
    List<AppSetting> rows, {
    _is.ColumnSelections<AppSettingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AppSetting>(
      rows,
      columns: columns?.call(AppSetting.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AppSetting]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AppSetting> updateRow(
    _is.DatabaseSession session,
    AppSetting row, {
    _is.ColumnSelections<AppSettingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AppSetting>(
      row,
      columns: columns?.call(AppSetting.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AppSetting] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AppSetting?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<AppSettingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AppSetting>(
      id,
      columnValues: columnValues(AppSetting.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AppSetting]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppSetting>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AppSettingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AppSettingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppSettingTable>? orderBy,
    _is.OrderByListBuilder<AppSettingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AppSetting>(
      columnValues: columnValues(AppSetting.t.updateTable),
      where: where(AppSetting.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AppSetting.t),
      orderByList: orderByList?.call(AppSetting.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AppSetting]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppSetting>> delete(
    _is.DatabaseSession session,
    List<AppSetting> rows, {
    _is.OrderByBuilder<AppSettingTable>? orderBy,
    _is.OrderByListBuilder<AppSettingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AppSetting>(
      rows,
      orderBy: orderBy?.call(AppSetting.t),
      orderByList: orderByList?.call(AppSetting.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AppSetting].
  Future<AppSetting> deleteRow(
    _is.DatabaseSession session,
    AppSetting row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AppSetting>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppSetting>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AppSettingTable> where,
    _is.OrderByBuilder<AppSettingTable>? orderBy,
    _is.OrderByListBuilder<AppSettingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AppSetting>(
      where: where(AppSetting.t),
      orderBy: orderBy?.call(AppSetting.t),
      orderByList: orderByList?.call(AppSetting.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppSettingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AppSetting>(
      where: where?.call(AppSetting.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AppSetting] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AppSettingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AppSetting>(
      where: where(AppSetting.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
