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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'crowd_level.dart' as _i8tr1avk;
import 'report_source.dart' as _iv92j06e;

/// A crowd or timed wait observation submitted for a place.
abstract class QueueReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      hasMeasuredWait: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasMeasuredWait'],
      ),
      source: _iv92j06e.ReportSource.fromJson(
        (jsonSerialization['source'] as String),
      ),
      isDemoData: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isDemoData'],
      ),
      note: jsonSerialization['note'] as String?,
      reportedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['reportedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int placeId;

  _i8tr1avk.CrowdLevel crowdLevel;

  int? waitMinutes;

  bool hasMeasuredWait;

  _iv92j06e.ReportSource source;

  bool isDemoData;

  String? note;

  DateTime reportedAt;

  /// Returns a shallow copy of this [QueueReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
