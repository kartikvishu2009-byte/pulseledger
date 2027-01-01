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
import 'transaction_category.dart' as _ih05epmw;
import 'transaction_type.dart' as _ilz5x00w;

/// A user-scoped income or expense transaction stored in PostgreSQL.
abstract class LedgerTransaction
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LedgerTransaction._({
    this.id,
    required this.ownerId,
    required this.title,
    required this.amountCents,
    required this.type,
    required this.category,
    this.note,
    required this.accountName,
    required this.occurredAt,
    required this.isRecurring,
    this.linkedGoalId,
    this.linkedSubscriptionId,
    required this.createdAt,
  });

  factory LedgerTransaction({
    int? id,
    required _is.UuidValue ownerId,
    required String title,
    required int amountCents,
    required _ilz5x00w.TransactionType type,
    required _ih05epmw.TransactionCategory category,
    String? note,
    required String accountName,
    required DateTime occurredAt,
    required bool isRecurring,
    int? linkedGoalId,
    int? linkedSubscriptionId,
    required DateTime createdAt,
  }) = _LedgerTransactionImpl;

  factory LedgerTransaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return LedgerTransaction(
      id: jsonSerialization['id'] as int?,
      ownerId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      title: jsonSerialization['title'] as String,
      amountCents: jsonSerialization['amountCents'] as int,
      type: _ilz5x00w.TransactionType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      category: _ih05epmw.TransactionCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      note: jsonSerialization['note'] as String?,
      accountName: jsonSerialization['accountName'] as String,
      occurredAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['occurredAt'],
      ),
      isRecurring: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isRecurring'],
      ),
      linkedGoalId: jsonSerialization['linkedGoalId'] as int?,
      linkedSubscriptionId: jsonSerialization['linkedSubscriptionId'] as int?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = LedgerTransactionTable();

  static const db = LedgerTransactionRepository._();

  @override
  int? id;

  _is.UuidValue ownerId;

  String title;

  int amountCents;

  _ilz5x00w.TransactionType type;

  _ih05epmw.TransactionCategory category;

  String? note;

  String accountName;

  DateTime occurredAt;

  bool isRecurring;

  int? linkedGoalId;

  int? linkedSubscriptionId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LedgerTransaction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LedgerTransaction copyWith({
    int? id,
    _is.UuidValue? ownerId,
    String? title,
    int? amountCents,
    _ilz5x00w.TransactionType? type,
    _ih05epmw.TransactionCategory? category,
    String? note,
    String? accountName,
    DateTime? occurredAt,
    bool? isRecurring,
    int? linkedGoalId,
    int? linkedSubscriptionId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LedgerTransaction',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'title': title,
      'amountCents': amountCents,
      'type': type.toJson(),
      'category': category.toJson(),
      if (note != null) 'note': note,
      'accountName': accountName,
      'occurredAt': occurredAt.toJson(),
      'isRecurring': isRecurring,
      if (linkedGoalId != null) 'linkedGoalId': linkedGoalId,
      if (linkedSubscriptionId != null)
        'linkedSubscriptionId': linkedSubscriptionId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LedgerTransaction',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'title': title,
      'amountCents': amountCents,
      'type': type.toJson(),
      'category': category.toJson(),
      if (note != null) 'note': note,
      'accountName': accountName,
      'occurredAt': occurredAt.toJson(),
      'isRecurring': isRecurring,
      if (linkedGoalId != null) 'linkedGoalId': linkedGoalId,
      if (linkedSubscriptionId != null)
        'linkedSubscriptionId': linkedSubscriptionId,
      'createdAt': createdAt.toJson(),
    };
  }

  static LedgerTransactionInclude include() {
    return LedgerTransactionInclude._();
  }

  static LedgerTransactionIncludeList includeList({
    _is.WhereExpressionBuilder<LedgerTransactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LedgerTransactionTable>? orderBy,
    _is.OrderByListBuilder<LedgerTransactionTable>? orderByList,
    LedgerTransactionInclude? include,
  }) {
    return LedgerTransactionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LedgerTransaction.t),
      orderByList: orderByList?.call(LedgerTransaction.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LedgerTransactionImpl extends LedgerTransaction {
  _LedgerTransactionImpl({
    int? id,
    required _is.UuidValue ownerId,
    required String title,
    required int amountCents,
    required _ilz5x00w.TransactionType type,
    required _ih05epmw.TransactionCategory category,
    String? note,
    required String accountName,
    required DateTime occurredAt,
    required bool isRecurring,
    int? linkedGoalId,
    int? linkedSubscriptionId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         title: title,
         amountCents: amountCents,
         type: type,
         category: category,
         note: note,
         accountName: accountName,
         occurredAt: occurredAt,
         isRecurring: isRecurring,
         linkedGoalId: linkedGoalId,
         linkedSubscriptionId: linkedSubscriptionId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [LedgerTransaction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LedgerTransaction copyWith({
    Object? id = _Undefined,
    _is.UuidValue? ownerId,
    String? title,
    int? amountCents,
    _ilz5x00w.TransactionType? type,
    _ih05epmw.TransactionCategory? category,
    Object? note = _Undefined,
    String? accountName,
    DateTime? occurredAt,
    bool? isRecurring,
    Object? linkedGoalId = _Undefined,
    Object? linkedSubscriptionId = _Undefined,
    DateTime? createdAt,
  }) {
    return LedgerTransaction(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      title: title ?? this.title,
      amountCents: amountCents ?? this.amountCents,
      type: type ?? this.type,
      category: category ?? this.category,
      note: note is String? ? note : this.note,
      accountName: accountName ?? this.accountName,
      occurredAt: occurredAt ?? this.occurredAt,
      isRecurring: isRecurring ?? this.isRecurring,
      linkedGoalId: linkedGoalId is int? ? linkedGoalId : this.linkedGoalId,
      linkedSubscriptionId: linkedSubscriptionId is int?
          ? linkedSubscriptionId
          : this.linkedSubscriptionId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class LedgerTransactionUpdateTable
    extends _is.UpdateTable<LedgerTransactionTable> {
  LedgerTransactionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> ownerId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.ownerId,
        value,
      );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<int, int> amountCents(int value) => _is.ColumnValue(
    table.amountCents,
    value,
  );

  _is.ColumnValue<_ilz5x00w.TransactionType, _ilz5x00w.TransactionType> type(
    _ilz5x00w.TransactionType value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<_ih05epmw.TransactionCategory, _ih05epmw.TransactionCategory>
  category(_ih05epmw.TransactionCategory value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<String, String> accountName(String value) => _is.ColumnValue(
    table.accountName,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> occurredAt(DateTime value) =>
      _is.ColumnValue(
        table.occurredAt,
        value,
      );

  _is.ColumnValue<bool, bool> isRecurring(bool value) => _is.ColumnValue(
    table.isRecurring,
    value,
  );

  _is.ColumnValue<int, int> linkedGoalId(int? value) => _is.ColumnValue(
    table.linkedGoalId,
    value,
  );

  _is.ColumnValue<int, int> linkedSubscriptionId(int? value) => _is.ColumnValue(
    table.linkedSubscriptionId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class LedgerTransactionTable extends _is.Table<int?> {
  LedgerTransactionTable({super.tableRelation})
    : super(tableName: 'ledger_transaction') {
    updateTable = LedgerTransactionUpdateTable(this);
    ownerId = _is.ColumnUuid(
      'ownerId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    amountCents = _is.ColumnInt(
      'amountCents',
      this,
    );
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    accountName = _is.ColumnString(
      'accountName',
      this,
    );
    occurredAt = _is.ColumnDateTime(
      'occurredAt',
      this,
    );
    isRecurring = _is.ColumnBool(
      'isRecurring',
      this,
    );
    linkedGoalId = _is.ColumnInt(
      'linkedGoalId',
      this,
    );
    linkedSubscriptionId = _is.ColumnInt(
      'linkedSubscriptionId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final LedgerTransactionUpdateTable updateTable;

  late final _is.ColumnUuid ownerId;

  late final _is.ColumnString title;

  late final _is.ColumnInt amountCents;

  late final _is.ColumnEnum<_ilz5x00w.TransactionType> type;

  late final _is.ColumnEnum<_ih05epmw.TransactionCategory> category;

  late final _is.ColumnString note;

  late final _is.ColumnString accountName;

  late final _is.ColumnDateTime occurredAt;

  late final _is.ColumnBool isRecurring;

  late final _is.ColumnInt linkedGoalId;

  late final _is.ColumnInt linkedSubscriptionId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerId,
    title,
    amountCents,
    type,
    category,
    note,
    accountName,
    occurredAt,
    isRecurring,
    linkedGoalId,
    linkedSubscriptionId,
    createdAt,
  ];
}

class LedgerTransactionInclude extends _is.IncludeObject {
  LedgerTransactionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LedgerTransaction.t;
}

class LedgerTransactionIncludeList extends _is.IncludeList {
  LedgerTransactionIncludeList._({
    _is.WhereExpressionBuilder<LedgerTransactionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LedgerTransaction.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LedgerTransaction.t;
}

class LedgerTransactionRepository {
  const LedgerTransactionRepository._();

  /// Returns a list of [LedgerTransaction]s matching the given query parameters.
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
  Future<List<LedgerTransaction>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LedgerTransactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LedgerTransactionTable>? orderBy,
    _is.OrderByListBuilder<LedgerTransactionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LedgerTransaction>(
      where: where?.call(LedgerTransaction.t),
      orderBy: orderBy?.call(LedgerTransaction.t),
      orderByList: orderByList?.call(LedgerTransaction.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LedgerTransaction]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LedgerTransaction.t`.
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
  _ida.Stream<List<LedgerTransaction>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LedgerTransactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LedgerTransactionTable>? orderBy,
    _is.OrderByListBuilder<LedgerTransactionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LedgerTransaction>(
      where: where?.call(LedgerTransaction.t),
      orderBy: orderBy?.call(LedgerTransaction.t),
      orderByList: orderByList?.call(LedgerTransaction.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LedgerTransaction] matching the given query parameters.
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
  Future<LedgerTransaction?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LedgerTransactionTable>? where,
    int? offset,
    _is.OrderByBuilder<LedgerTransactionTable>? orderBy,
    _is.OrderByListBuilder<LedgerTransactionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LedgerTransaction>(
      where: where?.call(LedgerTransaction.t),
      orderBy: orderBy?.call(LedgerTransaction.t),
      orderByList: orderByList?.call(LedgerTransaction.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LedgerTransaction] by its [id] or null if no such row exists.
  Future<LedgerTransaction?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LedgerTransaction>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LedgerTransaction]s in the list and returns the inserted rows.
  ///
  /// The returned [LedgerTransaction]s will have their `id` fields set.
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
  Future<List<LedgerTransaction>> insert(
    _is.DatabaseSession session,
    List<LedgerTransaction> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LedgerTransaction>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LedgerTransaction] and returns the inserted row.
  ///
  /// The returned [LedgerTransaction] will have its `id` field set.
  Future<LedgerTransaction> insertRow(
    _is.DatabaseSession session,
    LedgerTransaction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LedgerTransaction>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LedgerTransaction]s in the list and returns the resulting rows.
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
  /// The returned [LedgerTransaction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LedgerTransaction>> upsert(
    _is.DatabaseSession session,
    List<LedgerTransaction> rows, {
    required _is.ColumnSelections<LedgerTransactionTable> conflictColumns,
    _is.ColumnSelections<LedgerTransactionTable>? updateColumns,
    _is.WhereExpressionBuilder<LedgerTransactionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LedgerTransaction>(
      rows,
      conflictColumns: conflictColumns(LedgerTransaction.t),
      updateColumns: updateColumns?.call(LedgerTransaction.t),
      updateWhere: updateWhere?.call(LedgerTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LedgerTransaction] and returns the resulting row.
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
  /// The returned [LedgerTransaction] will have its `id` field set.
  Future<LedgerTransaction?> upsertRow(
    _is.DatabaseSession session,
    LedgerTransaction row, {
    required _is.ColumnSelections<LedgerTransactionTable> conflictColumns,
    _is.ColumnSelections<LedgerTransactionTable>? updateColumns,
    _is.WhereExpressionBuilder<LedgerTransactionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LedgerTransaction>(
      row,
      conflictColumns: conflictColumns(LedgerTransaction.t),
      updateColumns: updateColumns?.call(LedgerTransaction.t),
      updateWhere: updateWhere?.call(LedgerTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates all [LedgerTransaction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LedgerTransaction>> update(
    _is.DatabaseSession session,
    List<LedgerTransaction> rows, {
    _is.ColumnSelections<LedgerTransactionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LedgerTransaction>(
      rows,
      columns: columns?.call(LedgerTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LedgerTransaction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LedgerTransaction> updateRow(
    _is.DatabaseSession session,
    LedgerTransaction row, {
    _is.ColumnSelections<LedgerTransactionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LedgerTransaction>(
      row,
      columns: columns?.call(LedgerTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LedgerTransaction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LedgerTransaction?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LedgerTransactionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LedgerTransaction>(
      id,
      columnValues: columnValues(LedgerTransaction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LedgerTransaction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LedgerTransaction>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LedgerTransactionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<LedgerTransactionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LedgerTransactionTable>? orderBy,
    _is.OrderByListBuilder<LedgerTransactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LedgerTransaction>(
      columnValues: columnValues(LedgerTransaction.t.updateTable),
      where: where(LedgerTransaction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LedgerTransaction.t),
      orderByList: orderByList?.call(LedgerTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LedgerTransaction]s in the list and returns the deleted rows.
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
  Future<List<LedgerTransaction>> delete(
    _is.DatabaseSession session,
    List<LedgerTransaction> rows, {
    _is.OrderByBuilder<LedgerTransactionTable>? orderBy,
    _is.OrderByListBuilder<LedgerTransactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LedgerTransaction>(
      rows,
      orderBy: orderBy?.call(LedgerTransaction.t),
      orderByList: orderByList?.call(LedgerTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LedgerTransaction].
  Future<LedgerTransaction> deleteRow(
    _is.DatabaseSession session,
    LedgerTransaction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LedgerTransaction>(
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
  Future<List<LedgerTransaction>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LedgerTransactionTable> where,
    _is.OrderByBuilder<LedgerTransactionTable>? orderBy,
    _is.OrderByListBuilder<LedgerTransactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LedgerTransaction>(
      where: where(LedgerTransaction.t),
      orderBy: orderBy?.call(LedgerTransaction.t),
      orderByList: orderByList?.call(LedgerTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LedgerTransactionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LedgerTransaction>(
      where: where?.call(LedgerTransaction.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LedgerTransaction] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LedgerTransactionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LedgerTransaction>(
      where: where(LedgerTransaction.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
