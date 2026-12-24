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
import 'package:waitway_client/src/protocol/protocol.dart' as _ivjws9vm;
import 'historical_bucket.dart' as _iz3gcahb;

/// Historical hourly wait profile and best time to visit recommendation.
abstract class HistoricalSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HistoricalSummary._({
    required this.placeId,
    required this.hasEnoughData,
    required this.totalMeasuredObservations,
    required this.minimumRequiredObservations,
    required this.buckets,
    this.bestWindowStartHour,
    this.bestWindowEndHour,
    this.bestWindowLabel,
    this.bestWindowAverageMinutes,
    this.peakWindowLabel,
    this.peakWindowAverageMinutes,
    required this.summaryMessage,
    required this.includesDemoData,
  });

  factory HistoricalSummary({
    required int placeId,
    required bool hasEnoughData,
    required int totalMeasuredObservations,
    required int minimumRequiredObservations,
    required List<_iz3gcahb.HistoricalBucket> buckets,
    int? bestWindowStartHour,
    int? bestWindowEndHour,
    String? bestWindowLabel,
    int? bestWindowAverageMinutes,
    String? peakWindowLabel,
    int? peakWindowAverageMinutes,
    required String summaryMessage,
    required bool includesDemoData,
  }) = _HistoricalSummaryImpl;

  factory HistoricalSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return HistoricalSummary(
      placeId: jsonSerialization['placeId'] as int,
      hasEnoughData: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasEnoughData'],
      ),
      totalMeasuredObservations:
          jsonSerialization['totalMeasuredObservations'] as int,
      minimumRequiredObservations:
          jsonSerialization['minimumRequiredObservations'] as int,
      buckets: _ivjws9vm.Protocol()
          .deserialize<List<_iz3gcahb.HistoricalBucket>>(
            jsonSerialization['buckets'],
          ),
      bestWindowStartHour: jsonSerialization['bestWindowStartHour'] as int?,
      bestWindowEndHour: jsonSerialization['bestWindowEndHour'] as int?,
      bestWindowLabel: jsonSerialization['bestWindowLabel'] as String?,
      bestWindowAverageMinutes:
          jsonSerialization['bestWindowAverageMinutes'] as int?,
      peakWindowLabel: jsonSerialization['peakWindowLabel'] as String?,
      peakWindowAverageMinutes:
          jsonSerialization['peakWindowAverageMinutes'] as int?,
      summaryMessage: jsonSerialization['summaryMessage'] as String,
      includesDemoData: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['includesDemoData'],
      ),
    );
  }

  int placeId;

  bool hasEnoughData;

  int totalMeasuredObservations;

  int minimumRequiredObservations;

  List<_iz3gcahb.HistoricalBucket> buckets;

  int? bestWindowStartHour;

  int? bestWindowEndHour;

  String? bestWindowLabel;

  int? bestWindowAverageMinutes;

  String? peakWindowLabel;

  int? peakWindowAverageMinutes;

  String summaryMessage;

  bool includesDemoData;

  /// Returns a shallow copy of this [HistoricalSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HistoricalSummary copyWith({
    int? placeId,
    bool? hasEnoughData,
    int? totalMeasuredObservations,
    int? minimumRequiredObservations,
    List<_iz3gcahb.HistoricalBucket>? buckets,
    int? bestWindowStartHour,
    int? bestWindowEndHour,
    String? bestWindowLabel,
    int? bestWindowAverageMinutes,
    String? peakWindowLabel,
    int? peakWindowAverageMinutes,
    String? summaryMessage,
    bool? includesDemoData,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HistoricalSummary',
      'placeId': placeId,
      'hasEnoughData': hasEnoughData,
      'totalMeasuredObservations': totalMeasuredObservations,
      'minimumRequiredObservations': minimumRequiredObservations,
      'buckets': buckets.toJson(valueToJson: (v) => v.toJson()),
      if (bestWindowStartHour != null)
        'bestWindowStartHour': bestWindowStartHour,
      if (bestWindowEndHour != null) 'bestWindowEndHour': bestWindowEndHour,
      if (bestWindowLabel != null) 'bestWindowLabel': bestWindowLabel,
      if (bestWindowAverageMinutes != null)
        'bestWindowAverageMinutes': bestWindowAverageMinutes,
      if (peakWindowLabel != null) 'peakWindowLabel': peakWindowLabel,
      if (peakWindowAverageMinutes != null)
        'peakWindowAverageMinutes': peakWindowAverageMinutes,
      'summaryMessage': summaryMessage,
      'includesDemoData': includesDemoData,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HistoricalSummary',
      'placeId': placeId,
      'hasEnoughData': hasEnoughData,
      'totalMeasuredObservations': totalMeasuredObservations,
      'minimumRequiredObservations': minimumRequiredObservations,
      'buckets': buckets.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (bestWindowStartHour != null)
        'bestWindowStartHour': bestWindowStartHour,
      if (bestWindowEndHour != null) 'bestWindowEndHour': bestWindowEndHour,
      if (bestWindowLabel != null) 'bestWindowLabel': bestWindowLabel,
      if (bestWindowAverageMinutes != null)
        'bestWindowAverageMinutes': bestWindowAverageMinutes,
      if (peakWindowLabel != null) 'peakWindowLabel': peakWindowLabel,
      if (peakWindowAverageMinutes != null)
        'peakWindowAverageMinutes': peakWindowAverageMinutes,
      'summaryMessage': summaryMessage,
      'includesDemoData': includesDemoData,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HistoricalSummaryImpl extends HistoricalSummary {
  _HistoricalSummaryImpl({
    required int placeId,
    required bool hasEnoughData,
    required int totalMeasuredObservations,
    required int minimumRequiredObservations,
    required List<_iz3gcahb.HistoricalBucket> buckets,
    int? bestWindowStartHour,
    int? bestWindowEndHour,
    String? bestWindowLabel,
    int? bestWindowAverageMinutes,
    String? peakWindowLabel,
    int? peakWindowAverageMinutes,
    required String summaryMessage,
    required bool includesDemoData,
  }) : super._(
         placeId: placeId,
         hasEnoughData: hasEnoughData,
         totalMeasuredObservations: totalMeasuredObservations,
         minimumRequiredObservations: minimumRequiredObservations,
         buckets: buckets,
         bestWindowStartHour: bestWindowStartHour,
         bestWindowEndHour: bestWindowEndHour,
         bestWindowLabel: bestWindowLabel,
         bestWindowAverageMinutes: bestWindowAverageMinutes,
         peakWindowLabel: peakWindowLabel,
         peakWindowAverageMinutes: peakWindowAverageMinutes,
         summaryMessage: summaryMessage,
         includesDemoData: includesDemoData,
       );

  /// Returns a shallow copy of this [HistoricalSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HistoricalSummary copyWith({
    int? placeId,
    bool? hasEnoughData,
    int? totalMeasuredObservations,
    int? minimumRequiredObservations,
    List<_iz3gcahb.HistoricalBucket>? buckets,
    Object? bestWindowStartHour = _Undefined,
    Object? bestWindowEndHour = _Undefined,
    Object? bestWindowLabel = _Undefined,
    Object? bestWindowAverageMinutes = _Undefined,
    Object? peakWindowLabel = _Undefined,
    Object? peakWindowAverageMinutes = _Undefined,
    String? summaryMessage,
    bool? includesDemoData,
  }) {
    return HistoricalSummary(
      placeId: placeId ?? this.placeId,
      hasEnoughData: hasEnoughData ?? this.hasEnoughData,
      totalMeasuredObservations:
          totalMeasuredObservations ?? this.totalMeasuredObservations,
      minimumRequiredObservations:
          minimumRequiredObservations ?? this.minimumRequiredObservations,
      buckets: buckets ?? this.buckets.map((e0) => e0.copyWith()).toList(),
      bestWindowStartHour: bestWindowStartHour is int?
          ? bestWindowStartHour
          : this.bestWindowStartHour,
      bestWindowEndHour: bestWindowEndHour is int?
          ? bestWindowEndHour
          : this.bestWindowEndHour,
      bestWindowLabel: bestWindowLabel is String?
          ? bestWindowLabel
          : this.bestWindowLabel,
      bestWindowAverageMinutes: bestWindowAverageMinutes is int?
          ? bestWindowAverageMinutes
          : this.bestWindowAverageMinutes,
      peakWindowLabel: peakWindowLabel is String?
          ? peakWindowLabel
          : this.peakWindowLabel,
      peakWindowAverageMinutes: peakWindowAverageMinutes is int?
          ? peakWindowAverageMinutes
          : this.peakWindowAverageMinutes,
      summaryMessage: summaryMessage ?? this.summaryMessage,
      includesDemoData: includesDemoData ?? this.includesDemoData,
    );
  }
}
