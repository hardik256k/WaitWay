import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/place_query_service.dart';
import '../services/demo_seed_service.dart';

/// Public read & discovery endpoint for WaitWay places and estimates.
class PlaceEndpoint extends Endpoint {
  final PlaceQueryService _queryService = const PlaceQueryService();

  /// Refreshes fictional sample observations for an explicit demo walkthrough.
  Future<int> refreshDemoSamples(Session session) {
    return const DemoSeedService().refreshRecentSamples(session);
  }

  /// Returns aggregated home dashboard data across all six categories.
  Future<HomeDashboardData> getHomeDashboard(Session session) {
    return _queryService.getHomeDashboard(session);
  }

  /// Returns all service categories sorted by display order.
  Future<List<Category>> getCategories(Session session) {
    return _queryService.getCategories(session);
  }

  /// Lists places with optional search [query], [categorySlug] filter,
  /// and [sortBy] (`wait_asc`, `wait_desc`, `recent`, `name`).
  Future<List<PlaceSummary>> listPlaces(
    Session session, {
    String? query,
    String? categorySlug,
    String? sortBy,
  }) {
    return _queryService.listPlaceSummaries(
      session,
      query: query,
      categorySlug: categorySlug,
      sortBy: sortBy ?? 'wait_asc',
    );
  }

  /// Searches places by name, area, description, or category.
  Future<List<PlaceSummary>> searchPlaces(
    Session session,
    String query, {
    String? categorySlug,
    String? sortBy,
  }) {
    return _queryService.listPlaceSummaries(
      session,
      query: query,
      categorySlug: categorySlug,
      sortBy: sortBy ?? 'wait_asc',
    );
  }

  /// Retrieves complete details, recent reports, historical profile, and
  /// comparable alternatives for [placeId].
  Future<PlaceDetail?> getPlaceDetails(
    Session session,
    int placeId, {
    int? timezoneOffsetMinutes,
  }) {
    return _queryService.getPlaceDetail(
      session,
      placeId,
      timezoneOffsetMinutes: timezoneOffsetMinutes ?? 330,
    );
  }

  /// Finds comparable lower-wait alternatives in the same category as [placeId].
  Future<List<SmartAlternative>> findAlternatives(
    Session session,
    int placeId,
  ) {
    return _queryService.findAlternatives(session, placeId);
  }
}
