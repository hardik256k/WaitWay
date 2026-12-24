import 'package:test/test.dart';
import 'package:waitway_server/src/generated/protocol.dart';
import 'package:waitway_server/src/services/wait_estimation_service.dart';

QueueReport _makeReport({
  required int placeId,
  required CrowdLevel crowdLevel,
  int? waitMinutes,
  ReportSource source = ReportSource.quickReport,
  bool isDemoData = false,
  required DateTime reportedAt,
}) {
  return QueueReport(
    placeId: placeId,
    crowdLevel: crowdLevel,
    waitMinutes: waitMinutes,
    hasMeasuredWait: waitMinutes != null,
    source: source,
    isDemoData: isDemoData,
    reportedAt: reportedAt,
  );
}

PlaceSummary _makeSummary({
  required int id,
  required int categoryId,
  required String serviceType,
  required String name,
  required WaitEstimate estimate,
}) {
  final category = Category(
    id: categoryId,
    slug: 'cat-$categoryId',
    name: 'Category $categoryId',
    hindiName: 'श्रेणी $categoryId',
    description: 'Test category',
    iconKey: 'restaurant',
    sortOrder: categoryId,
  );
  final place = Place(
    id: id,
    slug: 'place-$id',
    name: name,
    categoryId: categoryId,
    serviceType: serviceType,
    addressArea: 'Block $id',
    city: 'New Delhi',
    description: 'Test place',
    operatingHours: '09:00 – 18:00',
    isDemoData: true,
    createdAt: DateTime.utc(2026, 12, 1),
  );
  return PlaceSummary(
    place: place,
    category: category,
    estimate: estimate,
    recentReports: const [],
  );
}

void main() {
  const service = WaitEstimationService();
  final now = DateTime.utc(2026, 12, 23, 12, 0);

  group('WaitEstimationService.calculateEstimate', () {
    test('returns insufficientData when no reports exist', () {
      final estimate = service.calculateEstimate(
        placeId: 1,
        reports: const [],
        now: now,
      );

      expect(estimate.status, EstimateStatus.insufficientData);
      expect(estimate.estimatedMinutes, isNull);
      expect(estimate.measuredReportCount, 0);
      expect(estimate.crowdOnlyReportCount, 0);
      expect(estimate.latestCrowdLevel, isNull);
    });

    test(
      'never converts crowd-only reports into an estimated wait time',
      () {
        final reports = [
          _makeReport(
            placeId: 1,
            crowdLevel: CrowdLevel.longQueue,
            waitMinutes: null,
            reportedAt: now.subtract(const Duration(minutes: 5)),
          ),
          _makeReport(
            placeId: 1,
            crowdLevel: CrowdLevel.shortQueue,
            waitMinutes: null,
            reportedAt: now.subtract(const Duration(minutes: 15)),
          ),
        ];

        final estimate = service.calculateEstimate(
          placeId: 1,
          reports: reports,
          now: now,
        );

        expect(estimate.status, EstimateStatus.insufficientData);
        expect(estimate.estimatedMinutes, isNull);
        expect(estimate.latestCrowdLevel, CrowdLevel.longQueue);
        expect(estimate.measuredReportCount, 0);
        expect(estimate.crowdOnlyReportCount, 2);
        expect(estimate.recentReportCount, 2);
      },
    );

    test(
      'marks stale reports older than 90 minutes as unknown wait',
      () {
        final reports = [
          _makeReport(
            placeId: 2,
            crowdLevel: CrowdLevel.longQueue,
            waitMinutes: 25,
            reportedAt: now.subtract(const Duration(minutes: 120)),
          ),
          _makeReport(
            placeId: 2,
            crowdLevel: CrowdLevel.shortQueue,
            waitMinutes: 14,
            reportedAt: now.subtract(const Duration(hours: 4)),
          ),
        ];

        final estimate = service.calculateEstimate(
          placeId: 2,
          reports: reports,
          now: now,
        );

        expect(estimate.status, EstimateStatus.stale);
        expect(estimate.estimatedMinutes, isNull);
        expect(estimate.latestCrowdLevel, isNull);
        expect(estimate.allTimeReportCount, 2);
        expect(estimate.freshnessMinutes, 120);
        expect(estimate.freshnessLabel, contains('Stale'));
      },
    );

    test(
      'prefers recent measured observations over older ones and keeps crowd-only separate',
      () {
        final reports = [
          _makeReport(
            placeId: 3,
            crowdLevel: CrowdLevel.shortQueue,
            waitMinutes: 6,
            source: ReportSource.queueTimer,
            reportedAt: now.subtract(const Duration(minutes: 2)),
          ),
          _makeReport(
            placeId: 3,
            crowdLevel: CrowdLevel.longQueue,
            waitMinutes: null, // crowd-only must not skew numeric minutes
            reportedAt: now.subtract(const Duration(minutes: 4)),
          ),
          _makeReport(
            placeId: 3,
            crowdLevel: CrowdLevel.longQueue,
            waitMinutes: 30,
            reportedAt: now.subtract(const Duration(minutes: 75)),
          ),
        ];

        final estimate = service.calculateEstimate(
          placeId: 3,
          reports: reports,
          now: now,
        );

        expect(estimate.status, EstimateStatus.available);
        expect(estimate.estimatedMinutes, isNotNull);
        expect(estimate.estimatedMinutes!, lessThan(12));
        expect(estimate.measuredReportCount, 2);
        expect(estimate.crowdOnlyReportCount, 1);
        expect(estimate.minMinutes, 6);
        expect(estimate.maxMinutes, 30);
      },
    );
  });

  group('WaitEstimationService.calculateHistoricalSummary', () {
    test('reports insufficient data when below observation threshold', () {
      final reports = [
        _makeReport(
          placeId: 4,
          crowdLevel: CrowdLevel.shortQueue,
          waitMinutes: 10,
          reportedAt: DateTime.utc(2026, 12, 22, 5, 0),
        ),
        _makeReport(
          placeId: 4,
          crowdLevel: CrowdLevel.shortQueue,
          waitMinutes: 12,
          reportedAt: DateTime.utc(2026, 12, 22, 6, 0),
        ),
      ];

      final summary = service.calculateHistoricalSummary(
        placeId: 4,
        reports: reports,
      );

      expect(summary.hasEnoughData, isFalse);
      expect(summary.bestWindowLabel, isNull);
      expect(summary.totalMeasuredObservations, 2);
    });

    test('identifies quietest 2-hour window when enough data exists', () {
      // IST (+5:30): 10:00 IST -> 04:30 UTC, 11:00 IST -> 05:30 UTC, etc.
      final reports = [
        // 10 AM & 11 AM IST: busy (22, 24 min)
        _makeReport(
          placeId: 5,
          crowdLevel: CrowdLevel.longQueue,
          waitMinutes: 22,
          reportedAt: DateTime.utc(2026, 12, 21, 4, 45),
        ),
        _makeReport(
          placeId: 5,
          crowdLevel: CrowdLevel.longQueue,
          waitMinutes: 24,
          reportedAt: DateTime.utc(2026, 12, 21, 5, 45),
        ),
        // 2 PM & 3 PM IST: quiet (4, 5 min)
        _makeReport(
          placeId: 5,
          crowdLevel: CrowdLevel.noQueue,
          waitMinutes: 4,
          reportedAt: DateTime.utc(2026, 12, 21, 8, 45),
        ),
        _makeReport(
          placeId: 5,
          crowdLevel: CrowdLevel.noQueue,
          waitMinutes: 5,
          reportedAt: DateTime.utc(2026, 12, 21, 9, 45),
        ),
        // Additional day samples
        _makeReport(
          placeId: 5,
          crowdLevel: CrowdLevel.longQueue,
          waitMinutes: 20,
          reportedAt: DateTime.utc(2026, 12, 22, 4, 45),
        ),
        _makeReport(
          placeId: 5,
          crowdLevel: CrowdLevel.noQueue,
          waitMinutes: 3,
          reportedAt: DateTime.utc(2026, 12, 22, 8, 45),
        ),
      ];

      final summary = service.calculateHistoricalSummary(
        placeId: 5,
        reports: reports,
        timezoneOffsetMinutes: 330,
      );

      expect(summary.hasEnoughData, isTrue);
      expect(summary.bestWindowStartHour, 14);
      expect(summary.bestWindowEndHour, 16);
      expect(summary.bestWindowLabel, '2:00 PM – 4:00 PM');
      expect(summary.bestWindowAverageMinutes, lessThanOrEqualTo(5));
    });
  });

  group('WaitEstimationService.findComparableAlternatives', () {
    test(
      'recommends only same-category, same-service places with lower wait',
      () {
        final target = _makeSummary(
          id: 1,
          categoryId: 1,
          serviceType: 'quick_meal_counter',
          name: 'Busy Canteen',
          estimate: WaitEstimate(
            placeId: 1,
            status: EstimateStatus.available,
            estimatedMinutes: 20,
            measuredReportCount: 4,
            crowdOnlyReportCount: 0,
            recentReportCount: 4,
            allTimeReportCount: 10,
            freshnessLabel: '5m ago',
            confidenceLabel: 'High confidence',
            hasDemoData: true,
            hasLiveUserReports: false,
          ),
        );

        final fasterComparable = _makeSummary(
          id: 2,
          categoryId: 1,
          serviceType: 'quick_meal_counter',
          name: 'Quiet Mess',
          estimate: WaitEstimate(
            placeId: 2,
            status: EstimateStatus.available,
            estimatedMinutes: 4,
            measuredReportCount: 3,
            crowdOnlyReportCount: 0,
            recentReportCount: 3,
            allTimeReportCount: 8,
            freshnessLabel: '3m ago',
            confidenceLabel: 'High confidence',
            hasDemoData: true,
            hasLiveUserReports: false,
          ),
        );

        final busierComparable = _makeSummary(
          id: 3,
          categoryId: 1,
          serviceType: 'quick_meal_counter',
          name: 'Busier Canteen',
          estimate: WaitEstimate(
            placeId: 3,
            status: EstimateStatus.available,
            estimatedMinutes: 25,
            measuredReportCount: 3,
            crowdOnlyReportCount: 0,
            recentReportCount: 3,
            allTimeReportCount: 8,
            freshnessLabel: '4m ago',
            confidenceLabel: 'High confidence',
            hasDemoData: true,
            hasLiveUserReports: false,
          ),
        );

        final wrongService = _makeSummary(
          id: 4,
          categoryId: 1,
          serviceType: 'coffee_kiosk',
          name: 'Coffee Stand',
          estimate: WaitEstimate(
            placeId: 4,
            status: EstimateStatus.available,
            estimatedMinutes: 2,
            measuredReportCount: 3,
            crowdOnlyReportCount: 0,
            recentReportCount: 3,
            allTimeReportCount: 6,
            freshnessLabel: '2m ago',
            confidenceLabel: 'High confidence',
            hasDemoData: true,
            hasLiveUserReports: false,
          ),
        );

        final wrongCategory = _makeSummary(
          id: 5,
          categoryId: 2,
          serviceType: 'quick_meal_counter',
          name: 'Other Category',
          estimate: WaitEstimate(
            placeId: 5,
            status: EstimateStatus.available,
            estimatedMinutes: 1,
            measuredReportCount: 3,
            crowdOnlyReportCount: 0,
            recentReportCount: 3,
            allTimeReportCount: 6,
            freshnessLabel: '2m ago',
            confidenceLabel: 'High confidence',
            hasDemoData: true,
            hasLiveUserReports: false,
          ),
        );

        final alternatives = service.findComparableAlternatives(
          target: target,
          allSummaries: [
            target,
            fasterComparable,
            busierComparable,
            wrongService,
            wrongCategory,
          ],
        );

        expect(alternatives.length, 1);
        expect(alternatives.first.placeSummary.place.id, 2);
        expect(alternatives.first.minutesSaved, 16);
        expect(alternatives.first.reason, contains('16 min shorter wait'));
      },
    );
  });
}
