// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:waitway/main.dart';
import 'package:waitway/services/waitway_api.dart';
import 'package:waitway_client/waitway_client.dart';

class _FakeWaitWayApi implements WaitWayApi {
  final List<Category> categories = [
    Category(
      id: 1,
      slug: 'food_canteens',
      name: 'Food and canteens',
      hindiName: 'भोजन और कैंटीन',
      description: 'Campus messes and meal counters.',
      iconKey: 'restaurant',
      sortOrder: 1,
    ),
    Category(
      id: 2,
      slug: 'healthcare_labs',
      name: 'Healthcare registration and diagnostic labs',
      hindiName: 'स्वास्थ्य और जांच केंद्र',
      description: 'OPD check-in desks and pathology labs.',
      iconKey: 'medical',
      sortOrder: 2,
    ),
    Category(
      id: 3,
      slug: 'banking_counters',
      name: 'Banking service counters',
      hindiName: 'बैंक सेवा काउंटर',
      description: 'Teller windows and deposit counters.',
      iconKey: 'bank',
      sortOrder: 3,
    ),
    Category(
      id: 4,
      slug: 'government_services',
      name: 'Government and public services',
      hindiName: 'सरकारी और जन सेवाएं',
      description: 'Citizen seva kendras and civic counters.',
      iconKey: 'civic',
      sortOrder: 4,
    ),
    Category(
      id: 5,
      slug: 'transport_counters',
      name: 'Transport ticket counters',
      hindiName: 'परिवहन टिकट काउंटर',
      description: 'Metro concourse and bus ticket desks.',
      iconKey: 'transit',
      sortOrder: 5,
    ),
    Category(
      id: 6,
      slug: 'retail_checkout',
      name: 'Retail checkout',
      hindiName: 'रिटेल चेकआउट',
      description: 'Supermarket billing lanes.',
      iconKey: 'retail',
      sortOrder: 6,
    ),
  ];

  late final PlaceSummary busyPlace = PlaceSummary(
    place: Place(
      id: 101,
      slug: 'north-block-canteen',
      name: 'North Block Student Canteen',
      categoryId: 1,
      serviceType: 'quick_meal_counter',
      addressArea: 'North Campus',
      city: 'New Delhi',
      description: 'Main campus dining counter.',
      operatingHours: '08:00 AM – 09:00 PM',
      isDemoData: true,
      createdAt: DateTime.utc(2026, 12, 20),
    ),
    category: categories[0],
    estimate: WaitEstimate(
      placeId: 101,
      status: EstimateStatus.available,
      estimatedMinutes: 19,
      minMinutes: 16,
      maxMinutes: 22,
      latestCrowdLevel: CrowdLevel.longQueue,
      measuredReportCount: 4,
      crowdOnlyReportCount: 0,
      recentReportCount: 4,
      allTimeReportCount: 12,
      lastReportedAt: DateTime.now().toUtc().subtract(
        const Duration(minutes: 4),
      ),
      freshnessMinutes: 4,
      freshnessLabel: '4m ago',
      confidenceLabel: 'High confidence · 4 timed reports',
      hasDemoData: true,
      hasLiveUserReports: false,
    ),
    recentReports: const [],
  );

  late final PlaceSummary quietPlace = PlaceSummary(
    place: Place(
      id: 102,
      slug: 'green-terrace-mess',
      name: 'Green Terrace Express Mess',
      categoryId: 1,
      serviceType: 'quick_meal_counter',
      addressArea: 'Hostel Wing East',
      city: 'New Delhi',
      description: 'Faster express meal counter.',
      operatingHours: '07:30 AM – 09:30 PM',
      isDemoData: true,
      createdAt: DateTime.utc(2026, 12, 20),
    ),
    category: categories[0],
    estimate: WaitEstimate(
      placeId: 102,
      status: EstimateStatus.available,
      estimatedMinutes: 4,
      minMinutes: 3,
      maxMinutes: 5,
      latestCrowdLevel: CrowdLevel.noQueue,
      measuredReportCount: 3,
      crowdOnlyReportCount: 0,
      recentReportCount: 3,
      allTimeReportCount: 10,
      lastReportedAt: DateTime.now().toUtc().subtract(
        const Duration(minutes: 3),
      ),
      freshnessMinutes: 3,
      freshnessLabel: '3m ago',
      confidenceLabel: 'High confidence · 3 timed reports',
      hasDemoData: true,
      hasLiveUserReports: false,
    ),
    recentReports: const [],
  );

  int quickReportsCount = 0;
  int timedReportsCount = 0;
  int staffUpdatesCount = 0;

  @override
  Future<List<Category>> getCategories() async => categories;

  @override
  Future<HomeDashboardData> getHomeDashboard() async {
    return HomeDashboardData(
      categoryOverviews: categories.map((c) {
        return CategoryOverview(
          category: c,
          placeCount: 3,
          quieterCount: 1,
          lowestWaitMinutes: 4,
          topPlaceName: quietPlace.place.name,
        );
      }).toList(),
      recentlyUpdated: [quietPlace, busyPlace],
      quieterOptions: [quietPlace],
      totalPlaces: 18,
      totalReports:
          52 + quickReportsCount + timedReportsCount + staffUpdatesCount,
    );
  }

  @override
  Future<PlaceDetail?> getPlaceDetails(
    int placeId, {
    int? timezoneOffsetMinutes,
  }) async {
    final target = placeId == 102 ? quietPlace : busyPlace;
    return PlaceDetail(
      summary: target,
      recentReports: [
        QueueReport(
          placeId: target.place.id!,
          crowdLevel: target.estimate.latestCrowdLevel!,
          waitMinutes: target.estimate.estimatedMinutes,
          hasMeasuredWait: true,
          source: ReportSource.demoSeed,
          isDemoData: true,
          note: 'Sample observation',
          reportedAt: DateTime.now().toUtc().subtract(
            const Duration(minutes: 4),
          ),
        ),
      ],
      historicalSummary: HistoricalSummary(
        placeId: target.place.id!,
        hasEnoughData: true,
        totalMeasuredObservations: 12,
        minimumRequiredObservations: 6,
        buckets: [
          HistoricalBucket(
            hourOfDay: 12,
            label: '12p',
            averageMinutes: 20,
            observationCount: 3,
            dominantCrowdLevel: CrowdLevel.longQueue,
          ),
          HistoricalBucket(
            hourOfDay: 15,
            label: '3p',
            averageMinutes: 6,
            observationCount: 3,
            dominantCrowdLevel: CrowdLevel.noQueue,
          ),
          HistoricalBucket(
            hourOfDay: 16,
            label: '4p',
            averageMinutes: 5,
            observationCount: 3,
            dominantCrowdLevel: CrowdLevel.noQueue,
          ),
        ],
        bestWindowStartHour: 15,
        bestWindowEndHour: 17,
        bestWindowLabel: '3:00 PM – 5:00 PM',
        bestWindowAverageMinutes: 6,
        peakWindowLabel: '12:00 PM – 1:00 PM',
        peakWindowAverageMinutes: 20,
        summaryMessage: 'Historical pattern across 12 timed observations.',
        includesDemoData: true,
      ),
      alternatives: placeId == 101
          ? [
              SmartAlternative(
                placeSummary: quietPlace,
                minutesSaved: 15,
                sameServiceMatch: true,
                reason:
                    'Comparable service · ~15 min shorter wait (4 min vs 19 min).',
              ),
            ]
          : const [],
    );
  }

  @override
  Future<int> refreshDemoSamples() async => 0;

  @override
  Future<List<PlaceSummary>> listPlaces({
    String? query,
    String? categorySlug,
    String sortBy = 'wait_asc',
  }) async {
    final all = [quietPlace, busyPlace];
    return all.where((s) {
      if (categorySlug != null &&
          categorySlug.isNotEmpty &&
          s.category.slug != categorySlug) {
        return false;
      }
      final q = query?.trim().toLowerCase() ?? '';
      if (q.isNotEmpty && !s.place.name.toLowerCase().contains(q)) {
        return false;
      }
      return true;
    }).toList();
  }

  @override
  Future<WaitEstimate> submitQuickReport({
    required int placeId,
    required CrowdLevel crowdLevel,
    int? observedMinutes,
    String? note,
  }) async {
    quickReportsCount++;
    return busyPlace.estimate.copyWith(
      latestCrowdLevel: crowdLevel,
      estimatedMinutes: observedMinutes ?? busyPlace.estimate.estimatedMinutes,
      hasLiveUserReports: true,
    );
  }

  @override
  Future<WaitEstimate> submitStaffUpdate({
    required int placeId,
    required CrowdLevel crowdLevel,
    required int estimatedWaitMinutes,
    String? note,
  }) async {
    staffUpdatesCount++;
    return busyPlace.estimate.copyWith(
      latestCrowdLevel: crowdLevel,
      estimatedMinutes: estimatedWaitMinutes,
      hasLiveUserReports: true,
    );
  }

  @override
  Future<WaitEstimate> submitTimedReport({
    required int placeId,
    required int elapsedSeconds,
    required CrowdLevel crowdLevel,
    String? note,
  }) async {
    timedReportsCount++;
    return busyPlace.estimate.copyWith(
      latestCrowdLevel: crowdLevel,
      estimatedMinutes: (elapsedSeconds / 60.0).round(),
      hasLiveUserReports: true,
    );
  }
}

Future<void> _settleFrames(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 350));
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets(
    'WaitWay home, explore, place detail, quick report, timer, and staff demo flows work',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final api = _FakeWaitWayApi();
      await tester.pumpWidget(WaitWayApp(api: api));
      await _settleFrames(tester);

      // 1. Verify homepage hero & all 6 categories.
      expect(find.text('WaitWay'), findsWidgets);
      expect(find.text('Know the wait. Plan your day.'), findsWidgets);
      expect(
        find.text(
          'Helping people avoid unnecessary queues through live crowd reports and smarter visit timing.',
        ),
        findsOneWidget,
      );
      expect(find.text('Explore Places'), findsWidgets);
      expect(find.text('Food and canteens'), findsWidgets);
      expect(find.text('Retail checkout'), findsWidgets);
      expect(find.text('How WaitWay Works'), findsOneWidget);

      // 2. Navigate to Explore Places via hero CTA.
      await tester.tap(find.widgetWithText(ElevatedButton, 'Explore Places'));
      await _settleFrames(tester);

      expect(find.text('North Block Student Canteen'), findsOneWidget);
      expect(find.text('Green Terrace Express Mess'), findsOneWidget);

      // 3. Open Place Detail for North Block Student Canteen.
      await tester.tap(find.text('North Block Student Canteen'));
      await _settleFrames(tester);

      expect(find.text('Smart Comparable Alternatives'), findsOneWidget);
      expect(find.text('Save ~15 min'), findsOneWidget);
      expect(find.text('3:00 PM – 5:00 PM'), findsOneWidget);

      // 4. Open Quick Report sheet and verify English + Hindi buttons.
      await tester.tap(find.widgetWithText(ElevatedButton, 'Quick Report'));
      await _settleFrames(tester);

      expect(find.text('No queue'), findsWidgets);
      expect(find.text('कोई लाइन नहीं'), findsOneWidget);
      expect(find.text('Short queue'), findsWidgets);
      expect(find.text('छोटी लाइन'), findsOneWidget);
      expect(find.text('Long queue'), findsWidgets);
      expect(find.text('लंबी लाइन'), findsOneWidget);

      await tester.tap(find.text('No queue').last);
      await _settleFrames(tester);
      await tester.ensureVisible(find.text('Submit Report · रिपोर्ट भेजें'));
      await _settleFrames(tester);
      await tester.tap(find.text('Submit Report · रिपोर्ट भेजें'));
      await _settleFrames(tester);
      expect(api.quickReportsCount, 1);

      // 5. Open Queue Timer modal, start, finish, confirm, and submit.
      await tester.tap(find.widgetWithText(OutlinedButton, 'Queue Timer'));
      await _settleFrames(tester);

      expect(find.text('Live Queue Timer'), findsOneWidget);
      await tester.tap(find.widgetWithText(ElevatedButton, 'Start waiting'));
      await _settleFrames(tester);
      await tester.pump(const Duration(seconds: 2));

      await tester.tap(find.widgetWithText(ElevatedButton, 'Finish waiting'));
      await _settleFrames(tester);

      await tester.tap(find.widgetWithText(ElevatedButton, 'Confirm & Submit'));
      await _settleFrames(tester);
      expect(api.timedReportsCount, 1);

      // 6. Open Staff Demo workflow and submit a staff update.
      await tester.tap(find.text('Staff Demo'));
      await _settleFrames(tester);

      expect(
        find.text('DEMO STAFF WORKFLOW · PARTICIPATING COUNTER VIEW'),
        findsOneWidget,
      );
      await tester.ensureVisible(
        find.widgetWithText(ElevatedButton, 'Publish Staff Demo Update'),
      );
      await tester.tap(
        find.widgetWithText(ElevatedButton, 'Publish Staff Demo Update'),
      );
      await _settleFrames(tester);
      expect(api.staffUpdatesCount, 1);
    },
  );

  testWidgets('WaitWay renders cleanly on mobile viewport without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final api = _FakeWaitWayApi();
    await tester.pumpWidget(WaitWayApp(api: api));
    await _settleFrames(tester);

    expect(find.text('WaitWay'), findsWidgets);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Staff Demo'), findsOneWidget);
  });
  testWidgets(
    'Account preview switches to sign up and returns a demo profile',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(WaitWayApp(api: _FakeWaitWayApi()));
      await _settleFrames(tester);
      await tester.tap(find.text('Log in').first);
      await _settleFrames(tester);
      await tester.tap(find.text('Sign up'));
      await _settleFrames(tester);
      expect(find.text('Create your profile'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).at(0), 'Asha');
      await tester.enterText(
        find.byType(TextFormField).at(1),
        'asha@example.com',
      );
      await tester.ensureVisible(find.text('Create demo profile'));
      await tester.tap(find.text('Create demo profile'));
      await _settleFrames(tester);
      expect(find.text('Profile'), findsOneWidget);
    },
  );
  testWidgets('Homepage search carries the query to Explore', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(WaitWayApp(api: _FakeWaitWayApi()));
    await _settleFrames(tester);
    final search = find.byType(TextField).first;
    await tester.ensureVisible(search);
    await tester.enterText(search, 'North Block');
    final button = find.text('Find places');
    await tester.ensureVisible(button);
    await tester.tap(button);
    await _settleFrames(tester);
    expect(find.text('Explore Places'), findsWidgets);
    expect(find.text('North Block Student Canteen'), findsOneWidget);
    expect(find.text('Green Terrace Express Mess'), findsNothing);
  });

  testWidgets('Assistant opens a historical recommendation', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(WaitWayApp(api: _FakeWaitWayApi()));
    await _settleFrames(tester);
    await tester.tap(find.byTooltip('WaitWay Assistant'));
    await _settleFrames(tester);
    await tester.tap(find.text('When is the canteen quieter?'));
    await _settleFrames(tester);
    expect(find.textContaining('quieter observed window'), findsOneWidget);
    await tester.tap(find.text('Green Terrace Express Mess').last);
    await _settleFrames(tester);
    expect(find.text('Smart Visit Journey'), findsOneWidget);
    expect(find.text('Choose visit time'), findsOneWidget);
  });
}
