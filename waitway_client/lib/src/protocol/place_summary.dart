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
import 'category.dart' as _issw2w8j;
import 'place.dart' as _isaqapjx;
import 'queue_report.dart' as _io1z3de0;
import 'wait_estimate.dart' as _i31dw9a8;

/// Combined place, category, estimate, and recent reports view model.
abstract class PlaceSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlaceSummary._({
    required this.place,
    required this.category,
    required this.estimate,
    required this.recentReports,
  });

  factory PlaceSummary({
    required _isaqapjx.Place place,
    required _issw2w8j.Category category,
    required _i31dw9a8.WaitEstimate estimate,
    required List<_io1z3de0.QueueReport> recentReports,
  }) = _PlaceSummaryImpl;

  factory PlaceSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaceSummary(
      place: _ivjws9vm.Protocol().deserialize<_isaqapjx.Place>(
        jsonSerialization['place'],
      ),
      category: _ivjws9vm.Protocol().deserialize<_issw2w8j.Category>(
        jsonSerialization['category'],
      ),
      estimate: _ivjws9vm.Protocol().deserialize<_i31dw9a8.WaitEstimate>(
        jsonSerialization['estimate'],
      ),
      recentReports: _ivjws9vm.Protocol()
          .deserialize<List<_io1z3de0.QueueReport>>(
            jsonSerialization['recentReports'],
          ),
    );
  }

  _isaqapjx.Place place;

  _issw2w8j.Category category;

  _i31dw9a8.WaitEstimate estimate;

  List<_io1z3de0.QueueReport> recentReports;

  /// Returns a shallow copy of this [PlaceSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlaceSummary copyWith({
    _isaqapjx.Place? place,
    _issw2w8j.Category? category,
    _i31dw9a8.WaitEstimate? estimate,
    List<_io1z3de0.QueueReport>? recentReports,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaceSummary',
      'place': place.toJson(),
      'category': category.toJson(),
      'estimate': estimate.toJson(),
      'recentReports': recentReports.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaceSummary',
      'place': place.toJsonForProtocol(),
      'category': category.toJsonForProtocol(),
      'estimate': estimate.toJsonForProtocol(),
      'recentReports': recentReports.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PlaceSummaryImpl extends PlaceSummary {
  _PlaceSummaryImpl({
    required _isaqapjx.Place place,
    required _issw2w8j.Category category,
    required _i31dw9a8.WaitEstimate estimate,
    required List<_io1z3de0.QueueReport> recentReports,
  }) : super._(
         place: place,
         category: category,
         estimate: estimate,
         recentReports: recentReports,
       );

  /// Returns a shallow copy of this [PlaceSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlaceSummary copyWith({
    _isaqapjx.Place? place,
    _issw2w8j.Category? category,
    _i31dw9a8.WaitEstimate? estimate,
    List<_io1z3de0.QueueReport>? recentReports,
  }) {
    return PlaceSummary(
      place: place ?? this.place.copyWith(),
      category: category ?? this.category.copyWith(),
      estimate: estimate ?? this.estimate.copyWith(),
      recentReports:
          recentReports ??
          this.recentReports.map((e0) => e0.copyWith()).toList(),
    );
  }
}
