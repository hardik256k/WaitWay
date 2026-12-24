import 'package:waitway_client/waitway_client.dart';

/// Repository abstraction over Serverpod endpoints for testability and clean UI separation.
abstract class WaitWayApi {
  Future<HomeDashboardData> getHomeDashboard();

  Future<int> refreshDemoSamples();

  Future<List<Category>> getCategories();

  Future<List<PlaceSummary>> listPlaces({
    String? query,
    String? categorySlug,
    String sortBy = 'wait_asc',
  });

  Future<PlaceDetail?> getPlaceDetails(
    int placeId, {
    int? timezoneOffsetMinutes,
  });

  Future<WaitEstimate> submitQuickReport({
    required int placeId,
    required CrowdLevel crowdLevel,
    int? observedMinutes,
    String? note,
  });

  Future<WaitEstimate> submitTimedReport({
    required int placeId,
    required int elapsedSeconds,
    required CrowdLevel crowdLevel,
    String? note,
  });

  Future<WaitEstimate> submitStaffUpdate({
    required int placeId,
    required CrowdLevel crowdLevel,
    required int estimatedWaitMinutes,
    String? note,
  });
}

/// Live Serverpod RPC implementation of [WaitWayApi].
class ServerpodWaitWayApi implements WaitWayApi {
  final Client client;

  const ServerpodWaitWayApi(this.client);

  @override
  Future<HomeDashboardData> getHomeDashboard() {
    return client.place.getHomeDashboard();
  }

  @override
  Future<int> refreshDemoSamples() => client.place.refreshDemoSamples();

  @override
  Future<List<Category>> getCategories() {
    return client.place.getCategories();
  }

  @override
  Future<List<PlaceSummary>> listPlaces({
    String? query,
    String? categorySlug,
    String sortBy = 'wait_asc',
  }) {
    return client.place.listPlaces(
      query: query,
      categorySlug: categorySlug,
      sortBy: sortBy,
    );
  }

  @override
  Future<PlaceDetail?> getPlaceDetails(
    int placeId, {
    int? timezoneOffsetMinutes,
  }) {
    final offset =
        timezoneOffsetMinutes ?? DateTime.now().timeZoneOffset.inMinutes;
    return client.place.getPlaceDetails(
      placeId,
      timezoneOffsetMinutes: offset,
    );
  }

  @override
  Future<WaitEstimate> submitQuickReport({
    required int placeId,
    required CrowdLevel crowdLevel,
    int? observedMinutes,
    String? note,
  }) {
    return client.report.submitQuickReport(
      placeId,
      crowdLevel,
      observedMinutes: observedMinutes,
      note: note,
    );
  }

  @override
  Future<WaitEstimate> submitTimedReport({
    required int placeId,
    required int elapsedSeconds,
    required CrowdLevel crowdLevel,
    String? note,
  }) {
    return client.report.submitTimedReport(
      placeId,
      elapsedSeconds,
      crowdLevel,
      note: note,
    );
  }

  @override
  Future<WaitEstimate> submitStaffUpdate({
    required int placeId,
    required CrowdLevel crowdLevel,
    required int estimatedWaitMinutes,
    String? note,
  }) {
    return client.report.submitStaffUpdate(
      placeId,
      crowdLevel,
      estimatedWaitMinutes,
      note: note,
    );
  }
}
