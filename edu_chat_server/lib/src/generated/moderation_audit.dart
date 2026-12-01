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

abstract class ModerationAudit
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  ModerationAudit._({
    this.id,
    required this.actorId,
    required this.actorName,
    this.roomId,
    required this.action,
    this.targetType,
    this.targetId,
    this.details,
    required this.createdAt,
  });

  factory ModerationAudit({
    _is.UuidValue? id,
    required _is.UuidValue actorId,
    required String actorName,
    _is.UuidValue? roomId,
    required String action,
    String? targetType,
    String? targetId,
    String? details,
    required DateTime createdAt,
  }) = _ModerationAuditImpl;

  factory ModerationAudit.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModerationAudit(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      actorId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['actorId'],
      ),
      actorName: jsonSerialization['actorName'] as String,
      roomId: jsonSerialization['roomId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      action: jsonSerialization['action'] as String,
      targetType: jsonSerialization['targetType'] as String?,
      targetId: jsonSerialization['targetId'] as String?,
      details: jsonSerialization['details'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ModerationAuditTable();

  static const db = ModerationAuditRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue actorId;

  String actorName;

  _is.UuidValue? roomId;

  String action;

  String? targetType;

  String? targetId;

  String? details;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ModerationAudit]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ModerationAudit copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? actorId,
    String? actorName,
    _is.UuidValue? roomId = const _is.$UndefinedUuidValue(),
    String? action,
    String? targetType,
    String? targetId,
    String? details,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationAudit',
      if (id != null) 'id': id?.toJson(),
      'actorId': actorId.toJson(),
      'actorName': actorName,
      if (roomId != null) 'roomId': roomId?.toJson(),
      'action': action,
      if (targetType != null) 'targetType': targetType,
      if (targetId != null) 'targetId': targetId,
      if (details != null) 'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationAudit',
      if (id != null) 'id': id?.toJson(),
      'actorId': actorId.toJson(),
      'actorName': actorName,
      if (roomId != null) 'roomId': roomId?.toJson(),
      'action': action,
      if (targetType != null) 'targetType': targetType,
      if (targetId != null) 'targetId': targetId,
      if (details != null) 'details': details,
      'createdAt': createdAt.toJson(),
    };
  }

  static ModerationAuditInclude include() {
    return ModerationAuditInclude._();
  }

  static ModerationAuditIncludeList includeList({
    _is.WhereExpressionBuilder<ModerationAuditTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationAuditTable>? orderBy,
    _is.OrderByListBuilder<ModerationAuditTable>? orderByList,
    ModerationAuditInclude? include,
  }) {
    return ModerationAuditIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ModerationAudit.t),
      orderByList: orderByList?.call(ModerationAudit.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ModerationAuditImpl extends ModerationAudit {
  _ModerationAuditImpl({
    _is.UuidValue? id,
    required _is.UuidValue actorId,
    required String actorName,
    _is.UuidValue? roomId,
    required String action,
    String? targetType,
    String? targetId,
    String? details,
    required DateTime createdAt,
  }) : super._(
         id: id,
         actorId: actorId,
         actorName: actorName,
         roomId: roomId,
         action: action,
         targetType: targetType,
         targetId: targetId,
         details: details,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ModerationAudit]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ModerationAudit copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? actorId,
    String? actorName,
    _is.UuidValue? roomId = const _is.$UndefinedUuidValue(),
    String? action,
    Object? targetType = _Undefined,
    Object? targetId = _Undefined,
    Object? details = _Undefined,
    DateTime? createdAt,
  }) {
    return ModerationAudit(
      id: id is _is.UndefinedSentinel ? this.id : id,
      actorId: actorId ?? this.actorId,
      actorName: actorName ?? this.actorName,
      roomId: roomId is _is.UndefinedSentinel ? this.roomId : roomId,
      action: action ?? this.action,
      targetType: targetType is String? ? targetType : this.targetType,
      targetId: targetId is String? ? targetId : this.targetId,
      details: details is String? ? details : this.details,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ModerationAuditUpdateTable extends _is.UpdateTable<ModerationAuditTable> {
  ModerationAuditUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> actorId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.actorId,
        value,
      );

  _is.ColumnValue<String, String> actorName(String value) => _is.ColumnValue(
    table.actorName,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> roomId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.roomId,
        value,
      );

  _is.ColumnValue<String, String> action(String value) => _is.ColumnValue(
    table.action,
    value,
  );

  _is.ColumnValue<String, String> targetType(String? value) => _is.ColumnValue(
    table.targetType,
    value,
  );

  _is.ColumnValue<String, String> targetId(String? value) => _is.ColumnValue(
    table.targetId,
    value,
  );

  _is.ColumnValue<String, String> details(String? value) => _is.ColumnValue(
    table.details,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ModerationAuditTable extends _is.Table<_is.UuidValue?> {
  ModerationAuditTable({super.tableRelation})
    : super(tableName: 'moderation_audit') {
    updateTable = ModerationAuditUpdateTable(this);
    actorId = _is.ColumnUuid(
      'actorId',
      this,
    );
    actorName = _is.ColumnString(
      'actorName',
      this,
    );
    roomId = _is.ColumnUuid(
      'roomId',
      this,
    );
    action = _is.ColumnString(
      'action',
      this,
    );
    targetType = _is.ColumnString(
      'targetType',
      this,
    );
    targetId = _is.ColumnString(
      'targetId',
      this,
    );
    details = _is.ColumnString(
      'details',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ModerationAuditUpdateTable updateTable;

  late final _is.ColumnUuid actorId;

  late final _is.ColumnString actorName;

  late final _is.ColumnUuid roomId;

  late final _is.ColumnString action;

  late final _is.ColumnString targetType;

  late final _is.ColumnString targetId;

  late final _is.ColumnString details;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    actorId,
    actorName,
    roomId,
    action,
    targetType,
    targetId,
    details,
    createdAt,
  ];
}

class ModerationAuditInclude extends _is.IncludeObject {
  ModerationAuditInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => ModerationAudit.t;
}

class ModerationAuditIncludeList extends _is.IncludeList {
  ModerationAuditIncludeList._({
    _is.WhereExpressionBuilder<ModerationAuditTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ModerationAudit.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => ModerationAudit.t;
}

class ModerationAuditRepository {
  const ModerationAuditRepository._();

  /// Returns a list of [ModerationAudit]s matching the given query parameters.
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
  Future<List<ModerationAudit>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationAuditTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationAuditTable>? orderBy,
    _is.OrderByListBuilder<ModerationAuditTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ModerationAudit>(
      where: where?.call(ModerationAudit.t),
      orderBy: orderBy?.call(ModerationAudit.t),
      orderByList: orderByList?.call(ModerationAudit.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ModerationAudit]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ModerationAudit.t`.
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
  _ida.Stream<List<ModerationAudit>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationAuditTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationAuditTable>? orderBy,
    _is.OrderByListBuilder<ModerationAuditTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ModerationAudit>(
      where: where?.call(ModerationAudit.t),
      orderBy: orderBy?.call(ModerationAudit.t),
      orderByList: orderByList?.call(ModerationAudit.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ModerationAudit] matching the given query parameters.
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
  Future<ModerationAudit?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationAuditTable>? where,
    int? offset,
    _is.OrderByBuilder<ModerationAuditTable>? orderBy,
    _is.OrderByListBuilder<ModerationAuditTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ModerationAudit>(
      where: where?.call(ModerationAudit.t),
      orderBy: orderBy?.call(ModerationAudit.t),
      orderByList: orderByList?.call(ModerationAudit.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ModerationAudit] by its [id] or null if no such row exists.
  Future<ModerationAudit?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ModerationAudit>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ModerationAudit]s in the list and returns the inserted rows.
  ///
  /// The returned [ModerationAudit]s will have their `id` fields set.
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
  Future<List<ModerationAudit>> insert(
    _is.DatabaseSession session,
    List<ModerationAudit> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ModerationAudit>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ModerationAudit] and returns the inserted row.
  ///
  /// The returned [ModerationAudit] will have its `id` field set.
  Future<ModerationAudit> insertRow(
    _is.DatabaseSession session,
    ModerationAudit row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ModerationAudit>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ModerationAudit]s in the list and returns the resulting rows.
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
  /// The returned [ModerationAudit]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ModerationAudit>> upsert(
    _is.DatabaseSession session,
    List<ModerationAudit> rows, {
    required _is.ColumnSelections<ModerationAuditTable> conflictColumns,
    _is.ColumnSelections<ModerationAuditTable>? updateColumns,
    _is.WhereExpressionBuilder<ModerationAuditTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ModerationAudit>(
      rows,
      conflictColumns: conflictColumns(ModerationAudit.t),
      updateColumns: updateColumns?.call(ModerationAudit.t),
      updateWhere: updateWhere?.call(ModerationAudit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ModerationAudit] and returns the resulting row.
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
  /// The returned [ModerationAudit] will have its `id` field set.
  Future<ModerationAudit?> upsertRow(
    _is.DatabaseSession session,
    ModerationAudit row, {
    required _is.ColumnSelections<ModerationAuditTable> conflictColumns,
    _is.ColumnSelections<ModerationAuditTable>? updateColumns,
    _is.WhereExpressionBuilder<ModerationAuditTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ModerationAudit>(
      row,
      conflictColumns: conflictColumns(ModerationAudit.t),
      updateColumns: updateColumns?.call(ModerationAudit.t),
      updateWhere: updateWhere?.call(ModerationAudit.t),
      transaction: transaction,
    );
  }

  /// Updates all [ModerationAudit]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ModerationAudit>> update(
    _is.DatabaseSession session,
    List<ModerationAudit> rows, {
    _is.ColumnSelections<ModerationAuditTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ModerationAudit>(
      rows,
      columns: columns?.call(ModerationAudit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ModerationAudit]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ModerationAudit> updateRow(
    _is.DatabaseSession session,
    ModerationAudit row, {
    _is.ColumnSelections<ModerationAuditTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ModerationAudit>(
      row,
      columns: columns?.call(ModerationAudit.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ModerationAudit] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ModerationAudit?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<ModerationAuditUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ModerationAudit>(
      id,
      columnValues: columnValues(ModerationAudit.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ModerationAudit]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ModerationAudit>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ModerationAuditUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ModerationAuditTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationAuditTable>? orderBy,
    _is.OrderByListBuilder<ModerationAuditTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ModerationAudit>(
      columnValues: columnValues(ModerationAudit.t.updateTable),
      where: where(ModerationAudit.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ModerationAudit.t),
      orderByList: orderByList?.call(ModerationAudit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ModerationAudit]s in the list and returns the deleted rows.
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
  Future<List<ModerationAudit>> delete(
    _is.DatabaseSession session,
    List<ModerationAudit> rows, {
    _is.OrderByBuilder<ModerationAuditTable>? orderBy,
    _is.OrderByListBuilder<ModerationAuditTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ModerationAudit>(
      rows,
      orderBy: orderBy?.call(ModerationAudit.t),
      orderByList: orderByList?.call(ModerationAudit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ModerationAudit].
  Future<ModerationAudit> deleteRow(
    _is.DatabaseSession session,
    ModerationAudit row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ModerationAudit>(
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
  Future<List<ModerationAudit>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ModerationAuditTable> where,
    _is.OrderByBuilder<ModerationAuditTable>? orderBy,
    _is.OrderByListBuilder<ModerationAuditTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ModerationAudit>(
      where: where(ModerationAudit.t),
      orderBy: orderBy?.call(ModerationAudit.t),
      orderByList: orderByList?.call(ModerationAudit.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationAuditTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ModerationAudit>(
      where: where?.call(ModerationAudit.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ModerationAudit] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ModerationAuditTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ModerationAudit>(
      where: where(ModerationAudit.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
