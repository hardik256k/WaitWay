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
import 'estimate_status.dart' as _i3t4a52c;

/// Computed wait estimate and freshness metadata for a place.
abstract class WaitEstimate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WaitEstimate._({
    required this.placeId,
    required this.status,
    this.estimatedMinutes,
    this.minMinutes,
    this.maxMinutes,
    this.latestCrowdLevel,
    required this.measuredReportCount,
    required this.crowdOnlyReportCount,
    required this.recentReportCount,
    required this.allTimeReportCount,
    this.lastReportedAt,
    this.lastMeasuredAt,
    this.freshnessMinutes,
    required this.freshnessLabel,
    required this.confidenceLabel,
    required this.hasDemoData,
    required this.hasLiveUserReports,
  });

  factory WaitEstimate({
    required int placeId,
    required _i3t4a52c.EstimateStatus status,
    int? estimatedMinutes,
    int? minMinutes,
    int? maxMinutes,
    _i8tr1avk.CrowdLevel? latestCrowdLevel,
    required int measuredReportCount,
    required int crowdOnlyReportCount,
    required int recentReportCount,
    required int allTimeReportCount,
    DateTime? lastReportedAt,
    DateTime? lastMeasuredAt,
    int? freshnessMinutes,
    required String freshnessLabel,
    required String confidenceLabel,
    required bool hasDemoData,
    required bool hasLiveUserReports,
  }) = _WaitEstimateImpl;

  factory WaitEstimate.fromJson(Map<String, dynamic> jsonSerialization) {
    return WaitEstimate(
      placeId: jsonSerialization['placeId'] as int,
      status: _i3t4a52c.EstimateStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int?,
      minMinutes: jsonSerialization['minMinutes'] as int?,
      maxMinutes: jsonSerialization['maxMinutes'] as int?,
      latestCrowdLevel: jsonSerialization['latestCrowdLevel'] == null
          ? null
          : _i8tr1avk.CrowdLevel.fromJson(
              (jsonSerialization['latestCrowdLevel'] as String),
            ),
      measuredReportCount: jsonSerialization['measuredReportCount'] as int,
      crowdOnlyReportCount: jsonSerialization['crowdOnlyReportCount'] as int,
      recentReportCount: jsonSerialization['recentReportCount'] as int,
      allTimeReportCount: jsonSerialization['allTimeReportCount'] as int,
      lastReportedAt: jsonSerialization['lastReportedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastReportedAt'],
            ),
      lastMeasuredAt: jsonSerialization['lastMeasuredAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastMeasuredAt'],
            ),
      freshnessMinutes: jsonSerialization['freshnessMinutes'] as int?,
      freshnessLabel: jsonSerialization['freshnessLabel'] as String,
      confidenceLabel: jsonSerialization['confidenceLabel'] as String,
      hasDemoData: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasDemoData'],
      ),
      hasLiveUserReports: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasLiveUserReports'],
      ),
    );
  }

  int placeId;

  _i3t4a52c.EstimateStatus status;

  int? estimatedMinutes;

  int? minMinutes;

  int? maxMinutes;

  _i8tr1avk.CrowdLevel? latestCrowdLevel;

  int measuredReportCount;

  int crowdOnlyReportCount;

  int recentReportCount;

  int allTimeReportCount;

  DateTime? lastReportedAt;

  DateTime? lastMeasuredAt;

  int? freshnessMinutes;

  String freshnessLabel;

  String confidenceLabel;

  bool hasDemoData;

  bool hasLiveUserReports;

  /// Returns a shallow copy of this [WaitEstimate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WaitEstimate copyWith({
    int? placeId,
    _i3t4a52c.EstimateStatus? status,
    int? estimatedMinutes,
    int? minMinutes,
    int? maxMinutes,
    _i8tr1avk.CrowdLevel? latestCrowdLevel,
    int? measuredReportCount,
    int? crowdOnlyReportCount,
    int? recentReportCount,
    int? allTimeReportCount,
    DateTime? lastReportedAt = const _isc.$UndefinedDateTime(),
    DateTime? lastMeasuredAt = const _isc.$UndefinedDateTime(),
    int? freshnessMinutes,
    String? freshnessLabel,
    String? confidenceLabel,
    bool? hasDemoData,
    bool? hasLiveUserReports,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WaitEstimate',
      'placeId': placeId,
      'status': status.toJson(),
      if (estimatedMinutes != null) 'estimatedMinutes': estimatedMinutes,
      if (minMinutes != null) 'minMinutes': minMinutes,
      if (maxMinutes != null) 'maxMinutes': maxMinutes,
      if (latestCrowdLevel != null)
        'latestCrowdLevel': latestCrowdLevel?.toJson(),
      'measuredReportCount': measuredReportCount,
      'crowdOnlyReportCount': crowdOnlyReportCount,
      'recentReportCount': recentReportCount,
      'allTimeReportCount': allTimeReportCount,
      if (lastReportedAt != null) 'lastReportedAt': lastReportedAt?.toJson(),
      if (lastMeasuredAt != null) 'lastMeasuredAt': lastMeasuredAt?.toJson(),
      if (freshnessMinutes != null) 'freshnessMinutes': freshnessMinutes,
      'freshnessLabel': freshnessLabel,
      'confidenceLabel': confidenceLabel,
      'hasDemoData': hasDemoData,
      'hasLiveUserReports': hasLiveUserReports,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WaitEstimate',
      'placeId': placeId,
      'status': status.toJson(),
      if (estimatedMinutes != null) 'estimatedMinutes': estimatedMinutes,
      if (minMinutes != null) 'minMinutes': minMinutes,
      if (maxMinutes != null) 'maxMinutes': maxMinutes,
      if (latestCrowdLevel != null)
        'latestCrowdLevel': latestCrowdLevel?.toJson(),
      'measuredReportCount': measuredReportCount,
      'crowdOnlyReportCount': crowdOnlyReportCount,
      'recentReportCount': recentReportCount,
      'allTimeReportCount': allTimeReportCount,
      if (lastReportedAt != null) 'lastReportedAt': lastReportedAt?.toJson(),
      if (lastMeasuredAt != null) 'lastMeasuredAt': lastMeasuredAt?.toJson(),
      if (freshnessMinutes != null) 'freshnessMinutes': freshnessMinutes,
      'freshnessLabel': freshnessLabel,
      'confidenceLabel': confidenceLabel,
      'hasDemoData': hasDemoData,
      'hasLiveUserReports': hasLiveUserReports,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WaitEstimateImpl extends WaitEstimate {
  _WaitEstimateImpl({
    required int placeId,
    required _i3t4a52c.EstimateStatus status,
    int? estimatedMinutes,
    int? minMinutes,
    int? maxMinutes,
    _i8tr1avk.CrowdLevel? latestCrowdLevel,
    required int measuredReportCount,
    required int crowdOnlyReportCount,
    required int recentReportCount,
    required int allTimeReportCount,
    DateTime? lastReportedAt,
    DateTime? lastMeasuredAt,
    int? freshnessMinutes,
    required String freshnessLabel,
    required String confidenceLabel,
    required bool hasDemoData,
    required bool hasLiveUserReports,
  }) : super._(
         placeId: placeId,
         status: status,
         estimatedMinutes: estimatedMinutes,
         minMinutes: minMinutes,
         maxMinutes: maxMinutes,
         latestCrowdLevel: latestCrowdLevel,
         measuredReportCount: measuredReportCount,
         crowdOnlyReportCount: crowdOnlyReportCount,
         recentReportCount: recentReportCount,
         allTimeReportCount: allTimeReportCount,
         lastReportedAt: lastReportedAt,
         lastMeasuredAt: lastMeasuredAt,
         freshnessMinutes: freshnessMinutes,
         freshnessLabel: freshnessLabel,
         confidenceLabel: confidenceLabel,
         hasDemoData: hasDemoData,
         hasLiveUserReports: hasLiveUserReports,
       );

  /// Returns a shallow copy of this [WaitEstimate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WaitEstimate copyWith({
    int? placeId,
    _i3t4a52c.EstimateStatus? status,
    Object? estimatedMinutes = _Undefined,
    Object? minMinutes = _Undefined,
    Object? maxMinutes = _Undefined,
    Object? latestCrowdLevel = _Undefined,
    int? measuredReportCount,
    int? crowdOnlyReportCount,
    int? recentReportCount,
    int? allTimeReportCount,
    DateTime? lastReportedAt = const _isc.$UndefinedDateTime(),
    DateTime? lastMeasuredAt = const _isc.$UndefinedDateTime(),
    Object? freshnessMinutes = _Undefined,
    String? freshnessLabel,
    String? confidenceLabel,
    bool? hasDemoData,
    bool? hasLiveUserReports,
  }) {
    return WaitEstimate(
      placeId: placeId ?? this.placeId,
      status: status ?? this.status,
      estimatedMinutes: estimatedMinutes is int?
          ? estimatedMinutes
          : this.estimatedMinutes,
      minMinutes: minMinutes is int? ? minMinutes : this.minMinutes,
      maxMinutes: maxMinutes is int? ? maxMinutes : this.maxMinutes,
      latestCrowdLevel: latestCrowdLevel is _i8tr1avk.CrowdLevel?
          ? latestCrowdLevel
          : this.latestCrowdLevel,
      measuredReportCount: measuredReportCount ?? this.measuredReportCount,
      crowdOnlyReportCount: crowdOnlyReportCount ?? this.crowdOnlyReportCount,
      recentReportCount: recentReportCount ?? this.recentReportCount,
      allTimeReportCount: allTimeReportCount ?? this.allTimeReportCount,
      lastReportedAt: lastReportedAt is _isc.UndefinedSentinel
          ? this.lastReportedAt
          : lastReportedAt,
      lastMeasuredAt: lastMeasuredAt is _isc.UndefinedSentinel
          ? this.lastMeasuredAt
          : lastMeasuredAt,
      freshnessMinutes: freshnessMinutes is int?
          ? freshnessMinutes
          : this.freshnessMinutes,
      freshnessLabel: freshnessLabel ?? this.freshnessLabel,
      confidenceLabel: confidenceLabel ?? this.confidenceLabel,
      hasDemoData: hasDemoData ?? this.hasDemoData,
      hasLiveUserReports: hasLiveUserReports ?? this.hasLiveUserReports,
    );
  }
}
