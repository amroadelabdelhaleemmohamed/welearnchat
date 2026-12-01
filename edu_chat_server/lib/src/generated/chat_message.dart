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
import 'app_role.dart' as _iiuiw5y4;
import 'message_status.dart' as _i9mycug0;
import 'message_type.dart' as _iviomnvr;

abstract class ChatMessage
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  ChatMessage._({
    this.id,
    required this.roomId,
    required this.senderId,
    required this.senderName,
    this.senderRole,
    this.subjectName,
    required this.content,
    required this.status,
    required this.type,
    this.moderatedBy,
    this.moderatedAt,
    this.hiddenReason,
    required this.createdAt,
    this.deletedAt,
  });

  factory ChatMessage({
    _is.UuidValue? id,
    required _is.UuidValue roomId,
    required _is.UuidValue senderId,
    required String senderName,
    _iiuiw5y4.AppRole? senderRole,
    String? subjectName,
    required String content,
    required _i9mycug0.MessageStatus status,
    required _iviomnvr.MessageType type,
    _is.UuidValue? moderatedBy,
    DateTime? moderatedAt,
    String? hiddenReason,
    required DateTime createdAt,
    DateTime? deletedAt,
  }) = _ChatMessageImpl;

  factory ChatMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChatMessage(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      roomId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      senderId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['senderId'],
      ),
      senderName: jsonSerialization['senderName'] as String,
      senderRole: jsonSerialization['senderRole'] == null
          ? null
          : _iiuiw5y4.AppRole.fromJson(
              (jsonSerialization['senderRole'] as String),
            ),
      subjectName: jsonSerialization['subjectName'] as String?,
      content: jsonSerialization['content'] as String,
      status: _i9mycug0.MessageStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      type: _iviomnvr.MessageType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      moderatedBy: jsonSerialization['moderatedBy'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['moderatedBy'],
            ),
      moderatedAt: jsonSerialization['moderatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['moderatedAt'],
            ),
      hiddenReason: jsonSerialization['hiddenReason'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      deletedAt: jsonSerialization['deletedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['deletedAt']),
    );
  }

  static final t = ChatMessageTable();

  static const db = ChatMessageRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue roomId;

  _is.UuidValue senderId;

  String senderName;

  _iiuiw5y4.AppRole? senderRole;

  String? subjectName;

  String content;

  _i9mycug0.MessageStatus status;

  _iviomnvr.MessageType type;

  _is.UuidValue? moderatedBy;

  DateTime? moderatedAt;

  String? hiddenReason;

  DateTime createdAt;

  DateTime? deletedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ChatMessage copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? roomId,
    _is.UuidValue? senderId,
    String? senderName,
    _iiuiw5y4.AppRole? senderRole,
    String? subjectName,
    String? content,
    _i9mycug0.MessageStatus? status,
    _iviomnvr.MessageType? type,
    _is.UuidValue? moderatedBy = const _is.$UndefinedUuidValue(),
    DateTime? moderatedAt = const _is.$UndefinedDateTime(),
    String? hiddenReason,
    DateTime? createdAt,
    DateTime? deletedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChatMessage',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'senderId': senderId.toJson(),
      'senderName': senderName,
      if (senderRole != null) 'senderRole': senderRole?.toJson(),
      if (subjectName != null) 'subjectName': subjectName,
      'content': content,
      'status': status.toJson(),
      'type': type.toJson(),
      if (moderatedBy != null) 'moderatedBy': moderatedBy?.toJson(),
      if (moderatedAt != null) 'moderatedAt': moderatedAt?.toJson(),
      if (hiddenReason != null) 'hiddenReason': hiddenReason,
      'createdAt': createdAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChatMessage',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'senderId': senderId.toJson(),
      'senderName': senderName,
      if (senderRole != null) 'senderRole': senderRole?.toJson(),
      if (subjectName != null) 'subjectName': subjectName,
      'content': content,
      'status': status.toJson(),
      'type': type.toJson(),
      if (moderatedBy != null) 'moderatedBy': moderatedBy?.toJson(),
      if (moderatedAt != null) 'moderatedAt': moderatedAt?.toJson(),
      if (hiddenReason != null) 'hiddenReason': hiddenReason,
      'createdAt': createdAt.toJson(),
      if (deletedAt != null) 'deletedAt': deletedAt?.toJson(),
    };
  }

  static ChatMessageInclude include() {
    return ChatMessageInclude._();
  }

  static ChatMessageIncludeList includeList({
    _is.WhereExpressionBuilder<ChatMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChatMessageTable>? orderBy,
    _is.OrderByListBuilder<ChatMessageTable>? orderByList,
    ChatMessageInclude? include,
  }) {
    return ChatMessageIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChatMessage.t),
      orderByList: orderByList?.call(ChatMessage.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChatMessageImpl extends ChatMessage {
  _ChatMessageImpl({
    _is.UuidValue? id,
    required _is.UuidValue roomId,
    required _is.UuidValue senderId,
    required String senderName,
    _iiuiw5y4.AppRole? senderRole,
    String? subjectName,
    required String content,
    required _i9mycug0.MessageStatus status,
    required _iviomnvr.MessageType type,
    _is.UuidValue? moderatedBy,
    DateTime? moderatedAt,
    String? hiddenReason,
    required DateTime createdAt,
    DateTime? deletedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         senderId: senderId,
         senderName: senderName,
         senderRole: senderRole,
         subjectName: subjectName,
         content: content,
         status: status,
         type: type,
         moderatedBy: moderatedBy,
         moderatedAt: moderatedAt,
         hiddenReason: hiddenReason,
         createdAt: createdAt,
         deletedAt: deletedAt,
       );

  /// Returns a shallow copy of this [ChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ChatMessage copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? roomId,
    _is.UuidValue? senderId,
    String? senderName,
    Object? senderRole = _Undefined,
    Object? subjectName = _Undefined,
    String? content,
    _i9mycug0.MessageStatus? status,
    _iviomnvr.MessageType? type,
    _is.UuidValue? moderatedBy = const _is.$UndefinedUuidValue(),
    DateTime? moderatedAt = const _is.$UndefinedDateTime(),
    Object? hiddenReason = _Undefined,
    DateTime? createdAt,
    DateTime? deletedAt = const _is.$UndefinedDateTime(),
  }) {
    return ChatMessage(
      id: id is _is.UndefinedSentinel ? this.id : id,
      roomId: roomId ?? this.roomId,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      senderRole: senderRole is _iiuiw5y4.AppRole?
          ? senderRole
          : this.senderRole,
      subjectName: subjectName is String? ? subjectName : this.subjectName,
      content: content ?? this.content,
      status: status ?? this.status,
      type: type ?? this.type,
      moderatedBy: moderatedBy is _is.UndefinedSentinel
          ? this.moderatedBy
          : moderatedBy,
      moderatedAt: moderatedAt is _is.UndefinedSentinel
          ? this.moderatedAt
          : moderatedAt,
      hiddenReason: hiddenReason is String? ? hiddenReason : this.hiddenReason,
      createdAt: createdAt ?? this.createdAt,
      deletedAt: deletedAt is _is.UndefinedSentinel
          ? this.deletedAt
          : deletedAt,
    );
  }
}

class ChatMessageUpdateTable extends _is.UpdateTable<ChatMessageTable> {
  ChatMessageUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> roomId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.roomId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> senderId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.senderId,
        value,
      );

  _is.ColumnValue<String, String> senderName(String value) => _is.ColumnValue(
    table.senderName,
    value,
  );

  _is.ColumnValue<_iiuiw5y4.AppRole, _iiuiw5y4.AppRole> senderRole(
    _iiuiw5y4.AppRole? value,
  ) => _is.ColumnValue(
    table.senderRole,
    value,
  );

  _is.ColumnValue<String, String> subjectName(String? value) => _is.ColumnValue(
    table.subjectName,
    value,
  );

  _is.ColumnValue<String, String> content(String value) => _is.ColumnValue(
    table.content,
    value,
  );

  _is.ColumnValue<_i9mycug0.MessageStatus, _i9mycug0.MessageStatus> status(
    _i9mycug0.MessageStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<_iviomnvr.MessageType, _iviomnvr.MessageType> type(
    _iviomnvr.MessageType value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> moderatedBy(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.moderatedBy,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> moderatedAt(DateTime? value) =>
      _is.ColumnValue(
        table.moderatedAt,
        value,
      );

  _is.ColumnValue<String, String> hiddenReason(String? value) =>
      _is.ColumnValue(
        table.hiddenReason,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> deletedAt(DateTime? value) =>
      _is.ColumnValue(
        table.deletedAt,
        value,
      );
}

class ChatMessageTable extends _is.Table<_is.UuidValue?> {
  ChatMessageTable({super.tableRelation}) : super(tableName: 'chat_message') {
    updateTable = ChatMessageUpdateTable(this);
    roomId = _is.ColumnUuid(
      'roomId',
      this,
    );
    senderId = _is.ColumnUuid(
      'senderId',
      this,
    );
    senderName = _is.ColumnString(
      'senderName',
      this,
    );
    senderRole = _is.ColumnEnum(
      'senderRole',
      this,
      _is.EnumSerialization.byName,
    );
    subjectName = _is.ColumnString(
      'subjectName',
      this,
    );
    content = _is.ColumnString(
      'content',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    moderatedBy = _is.ColumnUuid(
      'moderatedBy',
      this,
    );
    moderatedAt = _is.ColumnDateTime(
      'moderatedAt',
      this,
    );
    hiddenReason = _is.ColumnString(
      'hiddenReason',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    deletedAt = _is.ColumnDateTime(
      'deletedAt',
      this,
    );
  }

  late final ChatMessageUpdateTable updateTable;

  late final _is.ColumnUuid roomId;

  late final _is.ColumnUuid senderId;

  late final _is.ColumnString senderName;

  late final _is.ColumnEnum<_iiuiw5y4.AppRole> senderRole;

  late final _is.ColumnString subjectName;

  late final _is.ColumnString content;

  late final _is.ColumnEnum<_i9mycug0.MessageStatus> status;

  late final _is.ColumnEnum<_iviomnvr.MessageType> type;

  late final _is.ColumnUuid moderatedBy;

  late final _is.ColumnDateTime moderatedAt;

  late final _is.ColumnString hiddenReason;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime deletedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    senderId,
    senderName,
    senderRole,
    subjectName,
    content,
    status,
    type,
    moderatedBy,
    moderatedAt,
    hiddenReason,
    createdAt,
    deletedAt,
  ];
}

class ChatMessageInclude extends _is.IncludeObject {
  ChatMessageInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => ChatMessage.t;
}

class ChatMessageIncludeList extends _is.IncludeList {
  ChatMessageIncludeList._({
    _is.WhereExpressionBuilder<ChatMessageTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ChatMessage.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => ChatMessage.t;
}

class ChatMessageRepository {
  const ChatMessageRepository._();

  /// Returns a list of [ChatMessage]s matching the given query parameters.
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
  Future<List<ChatMessage>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChatMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChatMessageTable>? orderBy,
    _is.OrderByListBuilder<ChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ChatMessage>(
      where: where?.call(ChatMessage.t),
      orderBy: orderBy?.call(ChatMessage.t),
      orderByList: orderByList?.call(ChatMessage.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ChatMessage]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ChatMessage.t`.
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
  _ida.Stream<List<ChatMessage>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChatMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChatMessageTable>? orderBy,
    _is.OrderByListBuilder<ChatMessageTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ChatMessage>(
      where: where?.call(ChatMessage.t),
      orderBy: orderBy?.call(ChatMessage.t),
      orderByList: orderByList?.call(ChatMessage.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ChatMessage] matching the given query parameters.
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
  Future<ChatMessage?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChatMessageTable>? where,
    int? offset,
    _is.OrderByBuilder<ChatMessageTable>? orderBy,
    _is.OrderByListBuilder<ChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ChatMessage>(
      where: where?.call(ChatMessage.t),
      orderBy: orderBy?.call(ChatMessage.t),
      orderByList: orderByList?.call(ChatMessage.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ChatMessage] by its [id] or null if no such row exists.
  Future<ChatMessage?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ChatMessage>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ChatMessage]s in the list and returns the inserted rows.
  ///
  /// The returned [ChatMessage]s will have their `id` fields set.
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
  Future<List<ChatMessage>> insert(
    _is.DatabaseSession session,
    List<ChatMessage> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ChatMessage>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ChatMessage] and returns the inserted row.
  ///
  /// The returned [ChatMessage] will have its `id` field set.
  Future<ChatMessage> insertRow(
    _is.DatabaseSession session,
    ChatMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ChatMessage>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ChatMessage]s in the list and returns the resulting rows.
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
  /// The returned [ChatMessage]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChatMessage>> upsert(
    _is.DatabaseSession session,
    List<ChatMessage> rows, {
    required _is.ColumnSelections<ChatMessageTable> conflictColumns,
    _is.ColumnSelections<ChatMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<ChatMessageTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ChatMessage>(
      rows,
      conflictColumns: conflictColumns(ChatMessage.t),
      updateColumns: updateColumns?.call(ChatMessage.t),
      updateWhere: updateWhere?.call(ChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ChatMessage] and returns the resulting row.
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
  /// The returned [ChatMessage] will have its `id` field set.
  Future<ChatMessage?> upsertRow(
    _is.DatabaseSession session,
    ChatMessage row, {
    required _is.ColumnSelections<ChatMessageTable> conflictColumns,
    _is.ColumnSelections<ChatMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<ChatMessageTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ChatMessage>(
      row,
      conflictColumns: conflictColumns(ChatMessage.t),
      updateColumns: updateColumns?.call(ChatMessage.t),
      updateWhere: updateWhere?.call(ChatMessage.t),
      transaction: transaction,
    );
  }

  /// Updates all [ChatMessage]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChatMessage>> update(
    _is.DatabaseSession session,
    List<ChatMessage> rows, {
    _is.ColumnSelections<ChatMessageTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ChatMessage>(
      rows,
      columns: columns?.call(ChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ChatMessage]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ChatMessage> updateRow(
    _is.DatabaseSession session,
    ChatMessage row, {
    _is.ColumnSelections<ChatMessageTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ChatMessage>(
      row,
      columns: columns?.call(ChatMessage.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ChatMessage] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ChatMessage?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<ChatMessageUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ChatMessage>(
      id,
      columnValues: columnValues(ChatMessage.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ChatMessage]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChatMessage>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ChatMessageUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ChatMessageTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChatMessageTable>? orderBy,
    _is.OrderByListBuilder<ChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ChatMessage>(
      columnValues: columnValues(ChatMessage.t.updateTable),
      where: where(ChatMessage.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChatMessage.t),
      orderByList: orderByList?.call(ChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ChatMessage]s in the list and returns the deleted rows.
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
  Future<List<ChatMessage>> delete(
    _is.DatabaseSession session,
    List<ChatMessage> rows, {
    _is.OrderByBuilder<ChatMessageTable>? orderBy,
    _is.OrderByListBuilder<ChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ChatMessage>(
      rows,
      orderBy: orderBy?.call(ChatMessage.t),
      orderByList: orderByList?.call(ChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ChatMessage].
  Future<ChatMessage> deleteRow(
    _is.DatabaseSession session,
    ChatMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ChatMessage>(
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
  Future<List<ChatMessage>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChatMessageTable> where,
    _is.OrderByBuilder<ChatMessageTable>? orderBy,
    _is.OrderByListBuilder<ChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ChatMessage>(
      where: where(ChatMessage.t),
      orderBy: orderBy?.call(ChatMessage.t),
      orderByList: orderByList?.call(ChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChatMessageTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ChatMessage>(
      where: where?.call(ChatMessage.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ChatMessage] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChatMessageTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ChatMessage>(
      where: where(ChatMessage.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
