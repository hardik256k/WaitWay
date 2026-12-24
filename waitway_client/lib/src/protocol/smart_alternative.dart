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
import 'place_summary.dart' as _ii5fgyds;

/// Comparable lower-wait alternative place with supporting evidence.
abstract class SmartAlternative
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SmartAlternative._({
    required this.placeSummary,
    required this.minutesSaved,
    required this.sameServiceMatch,
    required this.reason,
  });

  factory SmartAlternative({
    required _ii5fgyds.PlaceSummary placeSummary,
    required int minutesSaved,
    required bool sameServiceMatch,
    required String reason,
  }) = _SmartAlternativeImpl;

  factory SmartAlternative.fromJson(Map<String, dynamic> jsonSerialization) {
    return SmartAlternative(
      placeSummary: _ivjws9vm.Protocol().deserialize<_ii5fgyds.PlaceSummary>(
        jsonSerialization['placeSummary'],
      ),
      minutesSaved: jsonSerialization['minutesSaved'] as int,
      sameServiceMatch: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['sameServiceMatch'],
      ),
      reason: jsonSerialization['reason'] as String,
    );
  }

  _ii5fgyds.PlaceSummary placeSummary;

  int minutesSaved;

  bool sameServiceMatch;

  String reason;

  /// Returns a shallow copy of this [SmartAlternative]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SmartAlternative copyWith({
    _ii5fgyds.PlaceSummary? placeSummary,
    int? minutesSaved,
    bool? sameServiceMatch,
    String? reason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SmartAlternative',
      'placeSummary': placeSummary.toJson(),
      'minutesSaved': minutesSaved,
      'sameServiceMatch': sameServiceMatch,
      'reason': reason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SmartAlternative',
      'placeSummary': placeSummary.toJsonForProtocol(),
      'minutesSaved': minutesSaved,
      'sameServiceMatch': sameServiceMatch,
      'reason': reason,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SmartAlternativeImpl extends SmartAlternative {
  _SmartAlternativeImpl({
    required _ii5fgyds.PlaceSummary placeSummary,
    required int minutesSaved,
    required bool sameServiceMatch,
    required String reason,
  }) : super._(
         placeSummary: placeSummary,
         minutesSaved: minutesSaved,
         sameServiceMatch: sameServiceMatch,
         reason: reason,
       );

  /// Returns a shallow copy of this [SmartAlternative]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SmartAlternative copyWith({
    _ii5fgyds.PlaceSummary? placeSummary,
    int? minutesSaved,
    bool? sameServiceMatch,
    String? reason,
  }) {
    return SmartAlternative(
      placeSummary: placeSummary ?? this.placeSummary.copyWith(),
      minutesSaved: minutesSaved ?? this.minutesSaved,
      sameServiceMatch: sameServiceMatch ?? this.sameServiceMatch,
      reason: reason ?? this.reason,
    );
  }
}
