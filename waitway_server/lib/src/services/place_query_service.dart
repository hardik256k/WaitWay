import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'wait_estimation_service.dart';

/// Database query and view-assembly service for WaitWay endpoints.
class PlaceQueryService {
  final WaitEstimationService estimationService;

  const PlaceQueryService({
    this.estimationService = const WaitEstimationService(),
  });

  /// Returns all categories ordered by [Category.sortOrder].
  Future<List<Category>> getCategories(Session session) {
    return Category.db.find(
      session,
      orderBy: (t) => t.sortOrder,
    );
  }

  /// Builds [PlaceSummary] rows for places matching optional [query] and
  /// [categorySlug], sorted by [sortBy] (`wait_asc`, `wait_desc`, `recent`, `name`).
  Future<List<PlaceSummary>> listPlaceSummaries(
    Session session, {
    String? query,
    String? categorySlug,
    String sortBy = 'wait_asc',
    DateTime? now,
  }) async {
    final categories = await getCategories(session);
    final categoryById = {for (final c in categories) c.id!: c};
    final categoryBySlug = {for (final c in categories) c.slug: c};

    int? filterCategoryId;
    if (categorySlug != null && categorySlug.trim().isNotEmpty) {
      final matched = categoryBySlug[categorySlug.trim()];
      if (matched == null) return [];
      filterCategoryId = matched.id;
    }

    final places = await Place.db.find(
      session,
      where: filterCategoryId != null
          ? (t) => t.categoryId.equals(filterCategoryId)
          : null,
      orderBy: (t) => t.name,
    );

    final trimmedQuery = query?.trim().toLowerCase() ?? '';
    final filteredPlaces = trimmedQuery.isEmpty
        ? places
        : places.where((p) {
            final catName =
                categoryById[p.categoryId]?.name.toLowerCase() ?? '';
            return p.name.toLowerCase().contains(trimmedQuery) ||
                p.addressArea.toLowerCase().contains(trimmedQuery) ||
                p.description.toLowerCase().contains(trimmedQuery) ||
                catName.contains(trimmedQuery);
          }).toList();

    if (filteredPlaces.isEmpty) return [];

    final allReports = await QueueReport.db.find(
      session,
      orderBy: (t) => t.reportedAt.desc(),
    );
    final reportsByPlace = <int, List<QueueReport>>{};
    for (final report in allReports) {
      reportsByPlace.putIfAbsent(report.placeId, () => []).add(report);
    }

    final summaries = <PlaceSummary>[];
    for (final place in filteredPlaces) {
      final category = categoryById[place.categoryId];
      if (category == null) continue;
      final placeReports = reportsByPlace[place.id!] ?? const <QueueReport>[];
      final estimate = estimationService.calculateEstimate(
        placeId: place.id!,
        reports: placeReports,
        now: now,
      );
      summaries.add(
        PlaceSummary(
          place: place,
          category: category,
          estimate: estimate,
          recentReports: placeReports.take(3).toList(),
        ),
      );
    }

    _sortSummaries(summaries, sortBy);
    return summaries;
  }

  /// Loads full [PlaceDetail] including recent reports, hourly historical profile,
  /// and comparable lower-wait alternatives.
  Future<PlaceDetail?> getPlaceDetail(
    Session session,
    int placeId, {
    int timezoneOffsetMinutes = 330,
    DateTime? now,
  }) async {
    final allSummaries = await listPlaceSummaries(session, now: now);
    final target = allSummaries.where((s) => s.place.id == placeId).firstOrNull;
    if (target == null) return null;

    final reports = await QueueReport.db.find(
      session,
      where: (t) => t.placeId.equals(placeId),
      orderBy: (t) => t.reportedAt.desc(),
    );

    final historical = estimationService.calculateHistoricalSummary(
      placeId: placeId,
      reports: reports,
      timezoneOffsetMinutes: timezoneOffsetMinutes,
    );

    final alternatives = estimationService.findComparableAlternatives(
      target: target,
      allSummaries: allSummaries,
    );

    return PlaceDetail(
      summary: target,
      recentReports: reports.take(12).toList(),
      historicalSummary: historical,
      alternatives: alternatives,
    );
  }

  /// Computes comparable lower-wait alternatives for [placeId].
  Future<List<SmartAlternative>> findAlternatives(
    Session session,
    int placeId, {
    DateTime? now,
  }) async {
    final allSummaries = await listPlaceSummaries(session, now: now);
    final target = allSummaries.where((s) => s.place.id == placeId).firstOrNull;
    if (target == null) return [];
    return estimationService.findComparableAlternatives(
      target: target,
      allSummaries: allSummaries,
    );
  }

  /// Assembles [HomeDashboardData] for WaitWay's landing screen.
  Future<HomeDashboardData> getHomeDashboard(
    Session session, {
    DateTime? now,
  }) async {
    final categories = await getCategories(session);
    final allSummaries = await listPlaceSummaries(
      session,
      sortBy: 'wait_asc',
      now: now,
    );
    final totalReports = await QueueReport.db.count(session);

    final overviews = <CategoryOverview>[];
    for (final category in categories) {
      final matching = allSummaries
          .where((s) => s.category.id == category.id)
          .toList();
      final available =
          matching
              .where(
                (s) =>
                    s.estimate.status == EstimateStatus.available &&
                    s.estimate.estimatedMinutes != null,
              )
              .toList()
            ..sort(
              (a, b) => a.estimate.estimatedMinutes!.compareTo(
                b.estimate.estimatedMinutes!,
              ),
            );
      final quieter = available
          .where((s) => s.estimate.estimatedMinutes! <= 8)
          .toList();

      overviews.add(
        CategoryOverview(
          category: category,
          placeCount: matching.length,
          quieterCount: quieter.length,
          lowestWaitMinutes: available.isNotEmpty
              ? available.first.estimate.estimatedMinutes
              : null,
          topPlaceName: available.isNotEmpty
              ? available.first.place.name
              : (matching.isNotEmpty ? matching.first.place.name : null),
        ),
      );
    }

    final recentlyUpdated = List<PlaceSummary>.from(allSummaries)
      ..removeWhere((s) => s.estimate.lastReportedAt == null);
    _sortSummaries(recentlyUpdated, 'recent');

    final quieterOptions = allSummaries
        .where(
          (s) =>
              s.estimate.status == EstimateStatus.available &&
              s.estimate.estimatedMinutes != null,
        )
        .toList();
    _sortSummaries(quieterOptions, 'wait_asc');

    return HomeDashboardData(
      categoryOverviews: overviews,
      recentlyUpdated: recentlyUpdated.take(6).toList(),
      quieterOptions: quieterOptions.take(6).toList(),
      totalPlaces: allSummaries.length,
      totalReports: totalReports,
    );
  }

  void _sortSummaries(List<PlaceSummary> items, String sortBy) {
    switch (sortBy) {
      case 'wait_desc':
        items.sort((a, b) {
          final wa = a.estimate.estimatedMinutes;
          final wb = b.estimate.estimatedMinutes;
          if (wa == null && wb == null) {
            return a.place.name.compareTo(b.place.name);
          }
          if (wa == null) return 1;
          if (wb == null) return -1;
          final cmp = wb.compareTo(wa);
          return cmp != 0 ? cmp : a.place.name.compareTo(b.place.name);
        });
      case 'recent':
        items.sort((a, b) {
          final ta = a.estimate.lastReportedAt;
          final tb = b.estimate.lastReportedAt;
          if (ta == null && tb == null) {
            return a.place.name.compareTo(b.place.name);
          }
          if (ta == null) return 1;
          if (tb == null) return -1;
          return tb.compareTo(ta);
        });
      case 'name':
        items.sort((a, b) => a.place.name.compareTo(b.place.name));
      case 'wait_asc':
      default:
        items.sort((a, b) {
          final wa = a.estimate.estimatedMinutes;
          final wb = b.estimate.estimatedMinutes;
          if (wa == null && wb == null) {
            return a.place.name.compareTo(b.place.name);
          }
          if (wa == null) return 1;
          if (wb == null) return -1;
          final cmp = wa.compareTo(wb);
          return cmp != 0 ? cmp : a.place.name.compareTo(b.place.name);
        });
    }
  }
}
