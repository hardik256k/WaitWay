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
import 'category_overview.dart' as _ict9k8uv;
import 'place_summary.dart' as _ii5fgyds;

/// Aggregated home dashboard payload.
abstract class HomeDashboardData
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HomeDashboardData._({
    required this.categoryOverviews,
    required this.recentlyUpdated,
    required this.quieterOptions,
    required this.totalPlaces,
    required this.totalReports,
  });

  factory HomeDashboardData({
    required List<_ict9k8uv.CategoryOverview> categoryOverviews,
    required List<_ii5fgyds.PlaceSummary> recentlyUpdated,
    required List<_ii5fgyds.PlaceSummary> quieterOptions,
    required int totalPlaces,
    required int totalReports,
  }) = _HomeDashboardDataImpl;

  factory HomeDashboardData.fromJson(Map<String, dynamic> jsonSerialization) {
    return HomeDashboardData(
      categoryOverviews: _ivjws9vm.Protocol()
          .deserialize<List<_ict9k8uv.CategoryOverview>>(
            jsonSerialization['categoryOverviews'],
          ),
      recentlyUpdated: _ivjws9vm.Protocol()
          .deserialize<List<_ii5fgyds.PlaceSummary>>(
            jsonSerialization['recentlyUpdated'],
          ),
      quieterOptions: _ivjws9vm.Protocol()
          .deserialize<List<_ii5fgyds.PlaceSummary>>(
            jsonSerialization['quieterOptions'],
          ),
      totalPlaces: jsonSerialization['totalPlaces'] as int,
      totalReports: jsonSerialization['totalReports'] as int,
    );
  }

  List<_ict9k8uv.CategoryOverview> categoryOverviews;

  List<_ii5fgyds.PlaceSummary> recentlyUpdated;

  List<_ii5fgyds.PlaceSummary> quieterOptions;

  int totalPlaces;

  int totalReports;

  /// Returns a shallow copy of this [HomeDashboardData]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HomeDashboardData copyWith({
    List<_ict9k8uv.CategoryOverview>? categoryOverviews,
    List<_ii5fgyds.PlaceSummary>? recentlyUpdated,
    List<_ii5fgyds.PlaceSummary>? quieterOptions,
    int? totalPlaces,
    int? totalReports,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HomeDashboardData',
      'categoryOverviews': categoryOverviews.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'recentlyUpdated': recentlyUpdated.toJson(valueToJson: (v) => v.toJson()),
      'quieterOptions': quieterOptions.toJson(valueToJson: (v) => v.toJson()),
      'totalPlaces': totalPlaces,
      'totalReports': totalReports,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HomeDashboardData',
      'categoryOverviews': categoryOverviews.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentlyUpdated': recentlyUpdated.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'quieterOptions': quieterOptions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'totalPlaces': totalPlaces,
      'totalReports': totalReports,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HomeDashboardDataImpl extends HomeDashboardData {
  _HomeDashboardDataImpl({
    required List<_ict9k8uv.CategoryOverview> categoryOverviews,
    required List<_ii5fgyds.PlaceSummary> recentlyUpdated,
    required List<_ii5fgyds.PlaceSummary> quieterOptions,
    required int totalPlaces,
    required int totalReports,
  }) : super._(
         categoryOverviews: categoryOverviews,
         recentlyUpdated: recentlyUpdated,
         quieterOptions: quieterOptions,
         totalPlaces: totalPlaces,
         totalReports: totalReports,
       );

  /// Returns a shallow copy of this [HomeDashboardData]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HomeDashboardData copyWith({
    List<_ict9k8uv.CategoryOverview>? categoryOverviews,
    List<_ii5fgyds.PlaceSummary>? recentlyUpdated,
    List<_ii5fgyds.PlaceSummary>? quieterOptions,
    int? totalPlaces,
    int? totalReports,
  }) {
    return HomeDashboardData(
      categoryOverviews:
          categoryOverviews ??
          this.categoryOverviews.map((e0) => e0.copyWith()).toList(),
      recentlyUpdated:
          recentlyUpdated ??
          this.recentlyUpdated.map((e0) => e0.copyWith()).toList(),
      quieterOptions:
          quieterOptions ??
          this.quieterOptions.map((e0) => e0.copyWith()).toList(),
      totalPlaces: totalPlaces ?? this.totalPlaces,
      totalReports: totalReports ?? this.totalReports,
    );
  }
}
