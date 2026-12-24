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
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:waitway_client/src/protocol/category.dart' as _icsbefs3;
import 'package:waitway_client/src/protocol/crowd_level.dart' as _ij9dhcma;
import 'package:waitway_client/src/protocol/historical_summary.dart'
    as _iseggw8m;
import 'package:waitway_client/src/protocol/home_dashboard_data.dart'
    as _ixc8v16p;
import 'package:waitway_client/src/protocol/place_detail.dart' as _i85u1zum;
import 'package:waitway_client/src/protocol/place_summary.dart' as _ia7aqjud;
import 'package:waitway_client/src/protocol/queue_report.dart' as _iivnj3kg;
import 'package:waitway_client/src/protocol/smart_alternative.dart'
    as _i2rvldy7;
import 'package:waitway_client/src/protocol/wait_estimate.dart' as _ih4r6b7e;
import 'protocol.dart' as _il2as5qe;

/// Public read & discovery endpoint for WaitWay places and estimates.
/// {@category Endpoint}
class EndpointPlace extends _isc.EndpointRef {
  EndpointPlace(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'place';

  /// Refreshes fictional sample observations for an explicit demo walkthrough.
  _ida.Future<int> refreshDemoSamples() => caller.callServerEndpoint<int>(
    'place',
    'refreshDemoSamples',
    {},
  );

  /// Returns aggregated home dashboard data across all six categories.
  _ida.Future<_ixc8v16p.HomeDashboardData> getHomeDashboard() =>
      caller.callServerEndpoint<_ixc8v16p.HomeDashboardData>(
        'place',
        'getHomeDashboard',
        {},
      );

  /// Returns all service categories sorted by display order.
  _ida.Future<List<_icsbefs3.Category>> getCategories() =>
      caller.callServerEndpoint<List<_icsbefs3.Category>>(
        'place',
        'getCategories',
        {},
      );

  /// Lists places with optional search [query], [categorySlug] filter,
  /// and [sortBy] (`wait_asc`, `wait_desc`, `recent`, `name`).
  _ida.Future<List<_ia7aqjud.PlaceSummary>> listPlaces({
    String? query,
    String? categorySlug,
    String? sortBy,
  }) => caller.callServerEndpoint<List<_ia7aqjud.PlaceSummary>>(
    'place',
    'listPlaces',
    {
      'query': query,
      'categorySlug': categorySlug,
      'sortBy': sortBy,
    },
  );

  /// Searches places by name, area, description, or category.
  _ida.Future<List<_ia7aqjud.PlaceSummary>> searchPlaces(
    String query, {
    String? categorySlug,
    String? sortBy,
  }) => caller.callServerEndpoint<List<_ia7aqjud.PlaceSummary>>(
    'place',
    'searchPlaces',
    {
      'query': query,
      'categorySlug': categorySlug,
      'sortBy': sortBy,
    },
  );

  /// Retrieves complete details, recent reports, historical profile, and
  /// comparable alternatives for [placeId].
  _ida.Future<_i85u1zum.PlaceDetail?> getPlaceDetails(
    int placeId, {
    int? timezoneOffsetMinutes,
  }) => caller.callServerEndpoint<_i85u1zum.PlaceDetail?>(
    'place',
    'getPlaceDetails',
    {
      'placeId': placeId,
      'timezoneOffsetMinutes': timezoneOffsetMinutes,
    },
  );

  /// Finds comparable lower-wait alternatives in the same category as [placeId].
  _ida.Future<List<_i2rvldy7.SmartAlternative>> findAlternatives(int placeId) =>
      caller.callServerEndpoint<List<_i2rvldy7.SmartAlternative>>(
        'place',
        'findAlternatives',
        {'placeId': placeId},
      );
}

/// Endpoint for submitting crowd/timer/staff reports and querying estimates.
/// {@category Endpoint}
class EndpointReport extends _isc.EndpointRef {
  EndpointReport(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'report';

  /// Submits a one-tap quick report (`noQueue`, `shortQueue`, or `longQueue`)
  /// with optional [observedMinutes].
  ///
  /// When [observedMinutes] is omitted, `hasMeasuredWait` remains `false` so
  /// crowd level alone is never converted into an estimated wait time.
  _ida.Future<_ih4r6b7e.WaitEstimate> submitQuickReport(
    int placeId,
    _ij9dhcma.CrowdLevel crowdLevel, {
    int? observedMinutes,
    String? note,
  }) => caller.callServerEndpoint<_ih4r6b7e.WaitEstimate>(
    'report',
    'submitQuickReport',
    {
      'placeId': placeId,
      'crowdLevel': crowdLevel,
      'observedMinutes': observedMinutes,
      'note': note,
    },
  );

  /// Submits a visitor-confirmed stopwatch queue timer observation.
  _ida.Future<_ih4r6b7e.WaitEstimate> submitTimedReport(
    int placeId,
    int elapsedSeconds,
    _ij9dhcma.CrowdLevel crowdLevel, {
    String? note,
  }) => caller.callServerEndpoint<_ih4r6b7e.WaitEstimate>(
    'report',
    'submitTimedReport',
    {
      'placeId': placeId,
      'elapsedSeconds': elapsedSeconds,
      'crowdLevel': crowdLevel,
      'note': note,
    },
  );

  /// Submits a demonstration staff update with explicit wait minutes and crowd.
  _ida.Future<_ih4r6b7e.WaitEstimate> submitStaffUpdate(
    int placeId,
    _ij9dhcma.CrowdLevel crowdLevel,
    int estimatedWaitMinutes, {
    String? note,
  }) => caller.callServerEndpoint<_ih4r6b7e.WaitEstimate>(
    'report',
    'submitStaffUpdate',
    {
      'placeId': placeId,
      'crowdLevel': crowdLevel,
      'estimatedWaitMinutes': estimatedWaitMinutes,
      'note': note,
    },
  );

  /// Calculates the current [WaitEstimate] for [placeId].
  _ida.Future<_ih4r6b7e.WaitEstimate> getWaitEstimate(int placeId) =>
      caller.callServerEndpoint<_ih4r6b7e.WaitEstimate>(
        'report',
        'getWaitEstimate',
        {'placeId': placeId},
      );

  /// Retrieves the historical hourly profile and best-time recommendation.
  _ida.Future<_iseggw8m.HistoricalSummary> getHistoricalSummary(
    int placeId, {
    int? timezoneOffsetMinutes,
  }) => caller.callServerEndpoint<_iseggw8m.HistoricalSummary>(
    'report',
    'getHistoricalSummary',
    {
      'placeId': placeId,
      'timezoneOffsetMinutes': timezoneOffsetMinutes,
    },
  );

  /// Retrieves the most recent [QueueReport] records for [placeId].
  _ida.Future<List<_iivnj3kg.QueueReport>> getRecentReports(
    int placeId, {
    int? limit,
  }) => caller.callServerEndpoint<List<_iivnj3kg.QueueReport>>(
    'report',
    'getRecentReports',
    {
      'placeId': placeId,
      'limit': limit,
    },
  );
}

/// Endpoint for idempotently seeding WaitWay's fictional demo data.
/// {@category Endpoint}
class EndpointSeed extends _isc.EndpointRef {
  EndpointSeed(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'seed';

  /// Seeds demo categories, places, and sample reports if missing.
  _ida.Future<Map<String, int>> seedDemoData() =>
      caller.callServerEndpoint<Map<String, int>>(
        'seed',
        'seedDemoData',
        {},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointPlace place = EndpointPlace(this);

  late final EndpointReport report = EndpointReport(this);

  late final EndpointSeed seed = EndpointSeed(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'place': place,
    'report': report,
    'seed': seed,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
