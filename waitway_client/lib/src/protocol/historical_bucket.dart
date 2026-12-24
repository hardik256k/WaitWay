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

/// Aggregated historical wait data for one hour-of-day bucket.
abstract class HistoricalBucket
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HistoricalBucket._({
    required this.hourOfDay,
    required this.label,
    this.averageMinutes,
    required this.observationCount,
    this.dominantCrowdLevel,
  });

  factory HistoricalBucket({
    required int hourOfDay,
    required String label,
    double? averageMinutes,
    required int observationCount,
    _i8tr1avk.CrowdLevel? dominantCrowdLevel,
  }) = _HistoricalBucketImpl;

  factory HistoricalBucket.fromJson(Map<String, dynamic> jsonSerialization) {
    return HistoricalBucket(
      hourOfDay: jsonSerialization['hourOfDay'] as int,
      label: jsonSerialization['label'] as String,
      averageMinutes: (jsonSerialization['averageMinutes'] as num?)?.toDouble(),
      observationCount: jsonSerialization['observationCount'] as int,
      dominantCrowdLevel: jsonSerialization['dominantCrowdLevel'] == null
          ? null
          : _i8tr1avk.CrowdLevel.fromJson(
              (jsonSerialization['dominantCrowdLevel'] as String),
            ),
    );
  }

  int hourOfDay;

  String label;

  double? averageMinutes;

  int observationCount;

  _i8tr1avk.CrowdLevel? dominantCrowdLevel;

  /// Returns a shallow copy of this [HistoricalBucket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HistoricalBucket copyWith({
    int? hourOfDay,
    String? label,
    double? averageMinutes,
    int? observationCount,
    _i8tr1avk.CrowdLevel? dominantCrowdLevel,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HistoricalBucket',
      'hourOfDay': hourOfDay,
      'label': label,
      if (averageMinutes != null) 'averageMinutes': averageMinutes,
      'observationCount': observationCount,
      if (dominantCrowdLevel != null)
        'dominantCrowdLevel': dominantCrowdLevel?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HistoricalBucket',
      'hourOfDay': hourOfDay,
      'label': label,
      if (averageMinutes != null) 'averageMinutes': averageMinutes,
      'observationCount': observationCount,
      if (dominantCrowdLevel != null)
        'dominantCrowdLevel': dominantCrowdLevel?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HistoricalBucketImpl extends HistoricalBucket {
  _HistoricalBucketImpl({
    required int hourOfDay,
    required String label,
    double? averageMinutes,
    required int observationCount,
    _i8tr1avk.CrowdLevel? dominantCrowdLevel,
  }) : super._(
         hourOfDay: hourOfDay,
         label: label,
         averageMinutes: averageMinutes,
         observationCount: observationCount,
         dominantCrowdLevel: dominantCrowdLevel,
       );

  /// Returns a shallow copy of this [HistoricalBucket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HistoricalBucket copyWith({
    int? hourOfDay,
    String? label,
    Object? averageMinutes = _Undefined,
    int? observationCount,
    Object? dominantCrowdLevel = _Undefined,
  }) {
    return HistoricalBucket(
      hourOfDay: hourOfDay ?? this.hourOfDay,
      label: label ?? this.label,
      averageMinutes: averageMinutes is double?
          ? averageMinutes
          : this.averageMinutes,
      observationCount: observationCount ?? this.observationCount,
      dominantCrowdLevel: dominantCrowdLevel is _i8tr1avk.CrowdLevel?
          ? dominantCrowdLevel
          : this.dominantCrowdLevel,
    );
  }
}
