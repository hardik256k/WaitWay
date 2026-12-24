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
import 'historical_summary.dart' as _iwwgt2nr;
import 'place_summary.dart' as _ii5fgyds;
import 'queue_report.dart' as _io1z3de0;
import 'smart_alternative.dart' as _ia0fz18a;

/// Full detail payload for a place page.
abstract class PlaceDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlaceDetail._({
    required this.summary,
    required this.recentReports,
    required this.historicalSummary,
    required this.alternatives,
  });

  factory PlaceDetail({
    required _ii5fgyds.PlaceSummary summary,
    required List<_io1z3de0.QueueReport> recentReports,
    required _iwwgt2nr.HistoricalSummary historicalSummary,
    required List<_ia0fz18a.SmartAlternative> alternatives,
  }) = _PlaceDetailImpl;

  factory PlaceDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaceDetail(
      summary: _ivjws9vm.Protocol().deserialize<_ii5fgyds.PlaceSummary>(
        jsonSerialization['summary'],
      ),
      recentReports: _ivjws9vm.Protocol()
          .deserialize<List<_io1z3de0.QueueReport>>(
            jsonSerialization['recentReports'],
          ),
      historicalSummary: _ivjws9vm.Protocol()
          .deserialize<_iwwgt2nr.HistoricalSummary>(
            jsonSerialization['historicalSummary'],
          ),
      alternatives: _ivjws9vm.Protocol()
          .deserialize<List<_ia0fz18a.SmartAlternative>>(
            jsonSerialization['alternatives'],
          ),
    );
  }

  _ii5fgyds.PlaceSummary summary;

  List<_io1z3de0.QueueReport> recentReports;

  _iwwgt2nr.HistoricalSummary historicalSummary;

  List<_ia0fz18a.SmartAlternative> alternatives;

  /// Returns a shallow copy of this [PlaceDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlaceDetail copyWith({
    _ii5fgyds.PlaceSummary? summary,
    List<_io1z3de0.QueueReport>? recentReports,
    _iwwgt2nr.HistoricalSummary? historicalSummary,
    List<_ia0fz18a.SmartAlternative>? alternatives,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaceDetail',
      'summary': summary.toJson(),
      'recentReports': recentReports.toJson(valueToJson: (v) => v.toJson()),
      'historicalSummary': historicalSummary.toJson(),
      'alternatives': alternatives.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaceDetail',
      'summary': summary.toJsonForProtocol(),
      'recentReports': recentReports.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'historicalSummary': historicalSummary.toJsonForProtocol(),
      'alternatives': alternatives.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PlaceDetailImpl extends PlaceDetail {
  _PlaceDetailImpl({
    required _ii5fgyds.PlaceSummary summary,
    required List<_io1z3de0.QueueReport> recentReports,
    required _iwwgt2nr.HistoricalSummary historicalSummary,
    required List<_ia0fz18a.SmartAlternative> alternatives,
  }) : super._(
         summary: summary,
         recentReports: recentReports,
         historicalSummary: historicalSummary,
         alternatives: alternatives,
       );

  /// Returns a shallow copy of this [PlaceDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlaceDetail copyWith({
    _ii5fgyds.PlaceSummary? summary,
    List<_io1z3de0.QueueReport>? recentReports,
    _iwwgt2nr.HistoricalSummary? historicalSummary,
    List<_ia0fz18a.SmartAlternative>? alternatives,
  }) {
    return PlaceDetail(
      summary: summary ?? this.summary.copyWith(),
      recentReports:
          recentReports ??
          this.recentReports.map((e0) => e0.copyWith()).toList(),
      historicalSummary: historicalSummary ?? this.historicalSummary.copyWith(),
      alternatives:
          alternatives ?? this.alternatives.map((e0) => e0.copyWith()).toList(),
    );
  }
}
