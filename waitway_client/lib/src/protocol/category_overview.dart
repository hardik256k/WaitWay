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

/// Category stats card data for the home dashboard.
abstract class CategoryOverview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CategoryOverview._({
    required this.category,
    required this.placeCount,
    required this.quieterCount,
    this.lowestWaitMinutes,
    this.topPlaceName,
  });

  factory CategoryOverview({
    required _issw2w8j.Category category,
    required int placeCount,
    required int quieterCount,
    int? lowestWaitMinutes,
    String? topPlaceName,
  }) = _CategoryOverviewImpl;

  factory CategoryOverview.fromJson(Map<String, dynamic> jsonSerialization) {
    return CategoryOverview(
      category: _ivjws9vm.Protocol().deserialize<_issw2w8j.Category>(
        jsonSerialization['category'],
      ),
      placeCount: jsonSerialization['placeCount'] as int,
      quieterCount: jsonSerialization['quieterCount'] as int,
      lowestWaitMinutes: jsonSerialization['lowestWaitMinutes'] as int?,
      topPlaceName: jsonSerialization['topPlaceName'] as String?,
    );
  }

  _issw2w8j.Category category;

  int placeCount;

  int quieterCount;

  int? lowestWaitMinutes;

  String? topPlaceName;

  /// Returns a shallow copy of this [CategoryOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CategoryOverview copyWith({
    _issw2w8j.Category? category,
    int? placeCount,
    int? quieterCount,
    int? lowestWaitMinutes,
    String? topPlaceName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CategoryOverview',
      'category': category.toJson(),
      'placeCount': placeCount,
      'quieterCount': quieterCount,
      if (lowestWaitMinutes != null) 'lowestWaitMinutes': lowestWaitMinutes,
      if (topPlaceName != null) 'topPlaceName': topPlaceName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CategoryOverview',
      'category': category.toJsonForProtocol(),
      'placeCount': placeCount,
      'quieterCount': quieterCount,
      if (lowestWaitMinutes != null) 'lowestWaitMinutes': lowestWaitMinutes,
      if (topPlaceName != null) 'topPlaceName': topPlaceName,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CategoryOverviewImpl extends CategoryOverview {
  _CategoryOverviewImpl({
    required _issw2w8j.Category category,
    required int placeCount,
    required int quieterCount,
    int? lowestWaitMinutes,
    String? topPlaceName,
  }) : super._(
         category: category,
         placeCount: placeCount,
         quieterCount: quieterCount,
         lowestWaitMinutes: lowestWaitMinutes,
         topPlaceName: topPlaceName,
       );

  /// Returns a shallow copy of this [CategoryOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CategoryOverview copyWith({
    _issw2w8j.Category? category,
    int? placeCount,
    int? quieterCount,
    Object? lowestWaitMinutes = _Undefined,
    Object? topPlaceName = _Undefined,
  }) {
    return CategoryOverview(
      category: category ?? this.category.copyWith(),
      placeCount: placeCount ?? this.placeCount,
      quieterCount: quieterCount ?? this.quieterCount,
      lowestWaitMinutes: lowestWaitMinutes is int?
          ? lowestWaitMinutes
          : this.lowestWaitMinutes,
      topPlaceName: topPlaceName is String? ? topPlaceName : this.topPlaceName,
    );
  }
}
