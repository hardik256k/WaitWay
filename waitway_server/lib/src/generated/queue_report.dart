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
import 'crowd_level.dart' as _i8tr1avk;
import 'report_source.dart' as _iv92j06e;

/// A crowd or timed wait observation submitted for a place.
abstract class QueueReport
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  QueueReport._({
    this.id,
    required this.placeId,
    required this.crowdLevel,
    this.waitMinutes,
    required this.hasMeasuredWait,
    required this.source,
    required this.isDemoData,
    this.note,
    required this.reportedAt,
  });

  factory QueueReport({
    int? id,
    required int placeId,
    required _i8tr1avk.CrowdLevel crowdLevel,
    int? waitMinutes,
    required bool hasMeasuredWait,
    required _iv92j06e.ReportSource source,
    required bool isDemoData,
    String? note,
    required DateTime reportedAt,
  }) = _QueueReportImpl;

  factory QueueReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueReport(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      crowdLevel: _i8tr1avk.CrowdLevel.fromJson(
        (jsonSerialization['crowdLevel'] as String),
      ),
      waitMinutes: jsonSerialization['waitMinutes'] as int?,
      hasMeasuredWait: _is.BoolJsonExtension.fromJson(
        jsonSerialization['hasMeasuredWait'],
      ),
      source: _iv92j06e.ReportSource.fromJson(
        (jsonSerialization['source'] as String),
      ),
      isDemoData: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isDemoData'],
      ),
      note: jsonSerialization['note'] as String?,
      reportedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['reportedAt'],
      ),
    );
  }

  static final t = QueueReportTable();

  static const db = QueueReportRepository._();

  @override
  int? id;

  int placeId;

  _i8tr1avk.CrowdLevel crowdLevel;

  int? waitMinutes;

  bool hasMeasuredWait;

  _iv92j06e.ReportSource source;

  bool isDemoData;

  String? note;

  DateTime reportedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [QueueReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QueueReport copyWith({
    int? id,
    int? placeId,
    _i8tr1avk.CrowdLevel? crowdLevel,
    int? waitMinutes,
    bool? hasMeasuredWait,
    _iv92j06e.ReportSource? source,
    bool? isDemoData,
    String? note,
    DateTime? reportedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueReport',
      if (id != null) 'id': id,
      'placeId': placeId,
      'crowdLevel': crowdLevel.toJson(),
      if (waitMinutes != null) 'waitMinutes': waitMinutes,
      'hasMeasuredWait': hasMeasuredWait,
      'source': source.toJson(),
      'isDemoData': isDemoData,
      if (note != null) 'note': note,
      'reportedAt': reportedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueReport',
      if (id != null) 'id': id,
      'placeId': placeId,
      'crowdLevel': crowdLevel.toJson(),
      if (waitMinutes != null) 'waitMinutes': waitMinutes,
      'hasMeasuredWait': hasMeasuredWait,
      'source': source.toJson(),
      'isDemoData': isDemoData,
      if (note != null) 'note': note,
      'reportedAt': reportedAt.toJson(),
    };
  }

  static QueueReportInclude include() {
    return QueueReportInclude._();
  }

  static QueueReportIncludeList includeList({
    _is.WhereExpressionBuilder<QueueReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QueueReportTable>? orderBy,
    _is.OrderByListBuilder<QueueReportTable>? orderByList,
    QueueReportInclude? include,
  }) {
    return QueueReportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QueueReport.t),
      orderByList: orderByList?.call(QueueReport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QueueReportImpl extends QueueReport {
  _QueueReportImpl({
    int? id,
    required int placeId,
    required _i8tr1avk.CrowdLevel crowdLevel,
    int? waitMinutes,
    required bool hasMeasuredWait,
    required _iv92j06e.ReportSource source,
    required bool isDemoData,
    String? note,
    required DateTime reportedAt,
  }) : super._(
         id: id,
         placeId: placeId,
         crowdLevel: crowdLevel,
         waitMinutes: waitMinutes,
         hasMeasuredWait: hasMeasuredWait,
         source: source,
         isDemoData: isDemoData,
         note: note,
         reportedAt: reportedAt,
       );

  /// Returns a shallow copy of this [QueueReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QueueReport copyWith({
    Object? id = _Undefined,
    int? placeId,
    _i8tr1avk.CrowdLevel? crowdLevel,
    Object? waitMinutes = _Undefined,
    bool? hasMeasuredWait,
    _iv92j06e.ReportSource? source,
    bool? isDemoData,
    Object? note = _Undefined,
    DateTime? reportedAt,
  }) {
    return QueueReport(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      crowdLevel: crowdLevel ?? this.crowdLevel,
      waitMinutes: waitMinutes is int? ? waitMinutes : this.waitMinutes,
      hasMeasuredWait: hasMeasuredWait ?? this.hasMeasuredWait,
      source: source ?? this.source,
      isDemoData: isDemoData ?? this.isDemoData,
      note: note is String? ? note : this.note,
      reportedAt: reportedAt ?? this.reportedAt,
    );
  }
}

class QueueReportUpdateTable extends _is.UpdateTable<QueueReportTable> {
  QueueReportUpdateTable(super.table);

  _is.ColumnValue<int, int> placeId(int value) => _is.ColumnValue(
    table.placeId,
    value,
  );

  _is.ColumnValue<_i8tr1avk.CrowdLevel, _i8tr1avk.CrowdLevel> crowdLevel(
    _i8tr1avk.CrowdLevel value,
  ) => _is.ColumnValue(
    table.crowdLevel,
    value,
  );

  _is.ColumnValue<int, int> waitMinutes(int? value) => _is.ColumnValue(
    table.waitMinutes,
    value,
  );

  _is.ColumnValue<bool, bool> hasMeasuredWait(bool value) => _is.ColumnValue(
    table.hasMeasuredWait,
    value,
  );

  _is.ColumnValue<_iv92j06e.ReportSource, _iv92j06e.ReportSource> source(
    _iv92j06e.ReportSource value,
  ) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<bool, bool> isDemoData(bool value) => _is.ColumnValue(
    table.isDemoData,
    value,
  );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> reportedAt(DateTime value) =>
      _is.ColumnValue(
        table.reportedAt,
        value,
      );
}

class QueueReportTable extends _is.Table<int?> {
  QueueReportTable({super.tableRelation}) : super(tableName: 'queue_report') {
    updateTable = QueueReportUpdateTable(this);
    placeId = _is.ColumnInt(
      'placeId',
      this,
    );
    crowdLevel = _is.ColumnEnum(
      'crowdLevel',
      this,
      _is.EnumSerialization.byName,
    );
    waitMinutes = _is.ColumnInt(
      'waitMinutes',
      this,
    );
    hasMeasuredWait = _is.ColumnBool(
      'hasMeasuredWait',
      this,
    );
    source = _is.ColumnEnum(
      'source',
      this,
      _is.EnumSerialization.byName,
    );
    isDemoData = _is.ColumnBool(
      'isDemoData',
      this,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    reportedAt = _is.ColumnDateTime(
      'reportedAt',
      this,
    );
  }

  late final QueueReportUpdateTable updateTable;

  late final _is.ColumnInt placeId;

  late final _is.ColumnEnum<_i8tr1avk.CrowdLevel> crowdLevel;

  late final _is.ColumnInt waitMinutes;

  late final _is.ColumnBool hasMeasuredWait;

  late final _is.ColumnEnum<_iv92j06e.ReportSource> source;

  late final _is.ColumnBool isDemoData;

  late final _is.ColumnString note;

  late final _is.ColumnDateTime reportedAt;

  @override
  List<_is.Column> get columns => [
    id,
    placeId,
    crowdLevel,
    waitMinutes,
    hasMeasuredWait,
    source,
    isDemoData,
    note,
    reportedAt,
  ];
}

class QueueReportInclude extends _is.IncludeObject {
  QueueReportInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => QueueReport.t;
}

class QueueReportIncludeList extends _is.IncludeList {
  QueueReportIncludeList._({
    _is.WhereExpressionBuilder<QueueReportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QueueReport.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => QueueReport.t;
}

class QueueReportRepository {
  const QueueReportRepository._();

  /// Returns a list of [QueueReport]s matching the given query parameters.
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
  Future<List<QueueReport>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QueueReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QueueReportTable>? orderBy,
    _is.OrderByListBuilder<QueueReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QueueReport>(
      where: where?.call(QueueReport.t),
      orderBy: orderBy?.call(QueueReport.t),
      orderByList: orderByList?.call(QueueReport.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QueueReport]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `QueueReport.t`.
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
  _ida.Stream<List<QueueReport>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QueueReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QueueReportTable>? orderBy,
    _is.OrderByListBuilder<QueueReportTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QueueReport>(
      where: where?.call(QueueReport.t),
      orderBy: orderBy?.call(QueueReport.t),
      orderByList: orderByList?.call(QueueReport.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QueueReport] matching the given query parameters.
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
  Future<QueueReport?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QueueReportTable>? where,
    int? offset,
    _is.OrderByBuilder<QueueReportTable>? orderBy,
    _is.OrderByListBuilder<QueueReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QueueReport>(
      where: where?.call(QueueReport.t),
      orderBy: orderBy?.call(QueueReport.t),
      orderByList: orderByList?.call(QueueReport.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QueueReport] by its [id] or null if no such row exists.
  Future<QueueReport?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QueueReport>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QueueReport]s in the list and returns the inserted rows.
  ///
  /// The returned [QueueReport]s will have their `id` fields set.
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
  Future<List<QueueReport>> insert(
    _is.DatabaseSession session,
    List<QueueReport> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QueueReport>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QueueReport] and returns the inserted row.
  ///
  /// The returned [QueueReport] will have its `id` field set.
  Future<QueueReport> insertRow(
    _is.DatabaseSession session,
    QueueReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QueueReport>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QueueReport]s in the list and returns the resulting rows.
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
  /// The returned [QueueReport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QueueReport>> upsert(
    _is.DatabaseSession session,
    List<QueueReport> rows, {
    required _is.ColumnSelections<QueueReportTable> conflictColumns,
    _is.ColumnSelections<QueueReportTable>? updateColumns,
    _is.WhereExpressionBuilder<QueueReportTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QueueReport>(
      rows,
      conflictColumns: conflictColumns(QueueReport.t),
      updateColumns: updateColumns?.call(QueueReport.t),
      updateWhere: updateWhere?.call(QueueReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QueueReport] and returns the resulting row.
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
  /// The returned [QueueReport] will have its `id` field set.
  Future<QueueReport?> upsertRow(
    _is.DatabaseSession session,
    QueueReport row, {
    required _is.ColumnSelections<QueueReportTable> conflictColumns,
    _is.ColumnSelections<QueueReportTable>? updateColumns,
    _is.WhereExpressionBuilder<QueueReportTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QueueReport>(
      row,
      conflictColumns: conflictColumns(QueueReport.t),
      updateColumns: updateColumns?.call(QueueReport.t),
      updateWhere: updateWhere?.call(QueueReport.t),
      transaction: transaction,
    );
  }

  /// Updates all [QueueReport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QueueReport>> update(
    _is.DatabaseSession session,
    List<QueueReport> rows, {
    _is.ColumnSelections<QueueReportTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QueueReport>(
      rows,
      columns: columns?.call(QueueReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QueueReport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QueueReport> updateRow(
    _is.DatabaseSession session,
    QueueReport row, {
    _is.ColumnSelections<QueueReportTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QueueReport>(
      row,
      columns: columns?.call(QueueReport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QueueReport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QueueReport?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<QueueReportUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QueueReport>(
      id,
      columnValues: columnValues(QueueReport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QueueReport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QueueReport>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QueueReportUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QueueReportTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QueueReportTable>? orderBy,
    _is.OrderByListBuilder<QueueReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QueueReport>(
      columnValues: columnValues(QueueReport.t.updateTable),
      where: where(QueueReport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QueueReport.t),
      orderByList: orderByList?.call(QueueReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QueueReport]s in the list and returns the deleted rows.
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
  Future<List<QueueReport>> delete(
    _is.DatabaseSession session,
    List<QueueReport> rows, {
    _is.OrderByBuilder<QueueReportTable>? orderBy,
    _is.OrderByListBuilder<QueueReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QueueReport>(
      rows,
      orderBy: orderBy?.call(QueueReport.t),
      orderByList: orderByList?.call(QueueReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QueueReport].
  Future<QueueReport> deleteRow(
    _is.DatabaseSession session,
    QueueReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QueueReport>(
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
  Future<List<QueueReport>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QueueReportTable> where,
    _is.OrderByBuilder<QueueReportTable>? orderBy,
    _is.OrderByListBuilder<QueueReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QueueReport>(
      where: where(QueueReport.t),
      orderBy: orderBy?.call(QueueReport.t),
      orderByList: orderByList?.call(QueueReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QueueReportTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QueueReport>(
      where: where?.call(QueueReport.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QueueReport] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QueueReportTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QueueReport>(
      where: where(QueueReport.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
