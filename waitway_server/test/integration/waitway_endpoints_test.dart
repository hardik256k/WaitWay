import 'package:test/test.dart';
import 'package:waitway_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given WaitWay endpoints', (sessionBuilder, endpoints) {
    test(
      'seedDemoData seeds 6 categories and 18 places without duplicates',
      () async {
        final first = await endpoints.seed.seedDemoData(sessionBuilder);
        expect(first['categoriesInserted'], 6);
        expect(first['placesInserted'], 18);
        expect(first['reportsInserted'], greaterThan(100));

        final second = await endpoints.seed.seedDemoData(sessionBuilder);
        expect(second['categoriesInserted'], 0);
        expect(second['placesInserted'], 0);
        expect(second['reportsInserted'], 0);

        final dashboard = await endpoints.place.getHomeDashboard(
          sessionBuilder,
        );
        expect(dashboard.categoryOverviews.length, 6);
        expect(dashboard.totalPlaces, 18);
        expect(dashboard.recentlyUpdated, isNotEmpty);
        expect(dashboard.quieterOptions, isNotEmpty);
      },
    );

    test(
      'listPlaces filters by category, searches by query, and handles empty matches',
      () async {
        await endpoints.seed.seedDemoData(sessionBuilder);

        final foodPlaces = await endpoints.place.listPlaces(
          sessionBuilder,
          categorySlug: 'food_canteens',
        );
        expect(foodPlaces.length, 3);
        expect(
          foodPlaces.every((p) => p.category.slug == 'food_canteens'),
          isTrue,
        );

        final searched = await endpoints.place.searchPlaces(
          sessionBuilder,
          'MetroCare',
        );
        expect(searched.length, 1);
        expect(searched.first.place.name, contains('MetroCare'));

        final empty = await endpoints.place.searchPlaces(
          sessionBuilder,
          'NonExistentLocationXYZ',
        );
        expect(empty, isEmpty);
      },
    );

    test(
      'quick crowd-only report does not fabricate wait minutes while timed/staff updates do',
      () async {
        await endpoints.seed.seedDemoData(sessionBuilder);

        final bankingPlaces = await endpoints.place.listPlaces(
          sessionBuilder,
          categorySlug: 'banking_counters',
        );
        final crowdOnlyPlace = bankingPlaces.firstWhere(
          (p) => p.place.slug == 'indraprastha-coop-counter',
        );
        expect(crowdOnlyPlace.estimate.status, EstimateStatus.insufficientData);
        expect(crowdOnlyPlace.estimate.estimatedMinutes, isNull);

        // Submitting another crowd-only quick report keeps numeric wait null.
        final afterCrowdTap = await endpoints.report.submitQuickReport(
          sessionBuilder,
          crowdOnlyPlace.place.id!,
          CrowdLevel.longQueue,
        );
        expect(afterCrowdTap.status, EstimateStatus.insufficientData);
        expect(afterCrowdTap.estimatedMinutes, isNull);
        expect(afterCrowdTap.latestCrowdLevel, CrowdLevel.longQueue);
        expect(afterCrowdTap.hasLiveUserReports, isTrue);

        // Submitting a Queue Timer measurement yields a live numeric estimate.
        final afterTimer = await endpoints.report.submitTimedReport(
          sessionBuilder,
          crowdOnlyPlace.place.id!,
          420, // 7 minutes
          CrowdLevel.shortQueue,
        );
        expect(afterTimer.status, EstimateStatus.available);
        expect(afterTimer.estimatedMinutes, 7);
        expect(afterTimer.measuredReportCount, 1);

        // Submitting a Staff Demo update updates the weighted estimate.
        final afterStaff = await endpoints.report.submitStaffUpdate(
          sessionBuilder,
          crowdOnlyPlace.place.id!,
          CrowdLevel.noQueue,
          2,
        );
        expect(afterStaff.status, EstimateStatus.available);
        expect(afterStaff.measuredReportCount, 2);
        expect(afterStaff.estimatedMinutes, inInclusiveRange(2, 7));
      },
    );

    test(
      'getPlaceDetails returns historical profile and comparable lower-wait alternatives',
      () async {
        await endpoints.seed.seedDemoData(sessionBuilder);

        final foodPlaces = await endpoints.place.listPlaces(
          sessionBuilder,
          categorySlug: 'food_canteens',
        );
        final busyCanteen = foodPlaces.firstWhere(
          (p) => p.place.slug == 'north-block-student-canteen',
        );

        final detail = await endpoints.place.getPlaceDetails(
          sessionBuilder,
          busyCanteen.place.id!,
        );

        expect(detail, isNotNull);
        expect(detail!.historicalSummary.hasEnoughData, isTrue);
        expect(detail.historicalSummary.bestWindowLabel, isNotNull);
        expect(detail.alternatives, isNotEmpty);
        expect(
          detail.alternatives.every(
            (a) =>
                a.placeSummary.category.id == detail.summary.category.id &&
                a.minutesSaved > 0,
          ),
          isTrue,
        );
      },
    );
  });
}
