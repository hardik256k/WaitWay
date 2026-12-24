import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class _CategorySpec {
  final String slug;
  final String name;
  final String hindiName;
  final String description;
  final String iconKey;
  final int sortOrder;

  const _CategorySpec({
    required this.slug,
    required this.name,
    required this.hindiName,
    required this.description,
    required this.iconKey,
    required this.sortOrder,
  });
}

enum _PlaceProfile {
  busy,
  moderate,
  quiet,
  crowdOnly,
  stale,
}

class _PlaceSpec {
  final String slug;
  final String name;
  final String categorySlug;
  final String serviceType;
  final String addressArea;
  final String city;
  final String description;
  final String operatingHours;
  final _PlaceProfile profile;
  final int baseWaitMinutes;
  final List<int> hourlyProfile; // 12 values for IST hours 9..20

  const _PlaceSpec({
    required this.slug,
    required this.name,
    required this.categorySlug,
    required this.serviceType,
    required this.addressArea,
    required this.city,
    required this.description,
    required this.operatingHours,
    required this.profile,
    required this.baseWaitMinutes,
    required this.hourlyProfile,
  });
}

/// Idempotent demo data seeder for WaitWay's six public service sectors.
class DemoSeedService {
  const DemoSeedService();

  static const List<_CategorySpec> _categories = [
    _CategorySpec(
      slug: 'food_canteens',
      name: 'Food and canteens',
      hindiName: 'भोजन और कैंटीन',
      description: 'Campus messes, dining halls, and quick meal counters.',
      iconKey: 'restaurant',
      sortOrder: 1,
    ),
    _CategorySpec(
      slug: 'healthcare_labs',
      name: 'Healthcare registration and diagnostic labs',
      hindiName: 'स्वास्थ्य और जांच केंद्र',
      description: 'OPD check-in desks, sample collection, and pathology labs.',
      iconKey: 'medical',
      sortOrder: 2,
    ),
    _CategorySpec(
      slug: 'banking_counters',
      name: 'Banking service counters',
      hindiName: 'बैंक सेवा काउंटर',
      description: 'Cash deposit desks, passbook updates, and teller windows.',
      iconKey: 'bank',
      sortOrder: 3,
    ),
    _CategorySpec(
      slug: 'government_services',
      name: 'Government and public services',
      hindiName: 'सरकारी और जन सेवाएं',
      description: 'Citizen seva kendras, ID verification, and civic desks.',
      iconKey: 'civic',
      sortOrder: 4,
    ),
    _CategorySpec(
      slug: 'transport_counters',
      name: 'Transport ticket counters',
      hindiName: 'परिवहन टिकट काउंटर',
      description: 'Metro concourse booths, feeder desks, and bus ticket bays.',
      iconKey: 'transit',
      sortOrder: 5,
    ),
    _CategorySpec(
      slug: 'retail_checkout',
      name: 'Retail checkout',
      hindiName: 'रिटेल चेकआउट',
      description:
          'Supermarket billing lanes and express self-assist counters.',
      iconKey: 'retail',
      sortOrder: 6,
    ),
  ];

  static const List<_PlaceSpec> _places = [
    // 1. Food and canteens
    _PlaceSpec(
      slug: 'north-block-student-canteen',
      name: 'North Block Student Canteen',
      categorySlug: 'food_canteens',
      serviceType: 'quick_meal_counter',
      addressArea: 'North Campus Block A',
      city: 'New Delhi',
      description:
          'Main thali and snack counter serving lunch rushes and evening breaks.',
      operatingHours: '08:00 AM – 09:00 PM',
      profile: _PlaceProfile.busy,
      baseWaitMinutes: 20,
      hourlyProfile: [8, 10, 14, 24, 28, 22, 11, 7, 9, 16, 18, 12],
    ),
    _PlaceSpec(
      slug: 'green-terrace-express-mess',
      name: 'Green Terrace Express Mess',
      categorySlug: 'food_canteens',
      serviceType: 'quick_meal_counter',
      addressArea: 'Hostel Wing East',
      city: 'New Delhi',
      description:
          'Dual-line express canteen offering comparable daily meals with faster turnover.',
      operatingHours: '07:30 AM – 09:30 PM',
      profile: _PlaceProfile.quiet,
      baseWaitMinutes: 4,
      hourlyProfile: [3, 4, 5, 8, 9, 6, 3, 2, 3, 5, 6, 4],
    ),
    _PlaceSpec(
      slug: 'atrium-courtyard-cafe',
      name: 'Atrium Courtyard Cafe',
      categorySlug: 'food_canteens',
      serviceType: 'quick_meal_counter',
      addressArea: 'Innovation Hub Ground Floor',
      city: 'New Delhi',
      description:
          'Grab-and-go meal bowls and hot beverage counter near the library courtyard.',
      operatingHours: '08:30 AM – 08:30 PM',
      profile: _PlaceProfile.moderate,
      baseWaitMinutes: 9,
      hourlyProfile: [5, 7, 9, 13, 15, 11, 6, 5, 7, 10, 9, 6],
    ),

    // 2. Healthcare registration and diagnostic labs
    _PlaceSpec(
      slug: 'metrocare-central-diagnostics',
      name: 'MetroCare Central Diagnostics',
      categorySlug: 'healthcare_labs',
      serviceType: 'diagnostic_registration',
      addressArea: 'Sector 14 Medical Plaza',
      city: 'New Delhi',
      description:
          'High-volume fasting blood panel and imaging registration desk.',
      operatingHours: '07:00 AM – 08:00 PM',
      profile: _PlaceProfile.busy,
      baseWaitMinutes: 24,
      hourlyProfile: [26, 29, 25, 18, 12, 9, 8, 10, 14, 16, 12, 9],
    ),
    _PlaceSpec(
      slug: 'pulsepoint-express-lab',
      name: 'PulsePoint Express Lab',
      categorySlug: 'healthcare_labs',
      serviceType: 'diagnostic_registration',
      addressArea: 'Ring Road Annex',
      city: 'New Delhi',
      description:
          'Comparable blood draw and diagnostic check-in hub two blocks east.',
      operatingHours: '07:00 AM – 08:30 PM',
      profile: _PlaceProfile.quiet,
      baseWaitMinutes: 5,
      hourlyProfile: [9, 10, 8, 6, 4, 3, 3, 4, 5, 6, 5, 4],
    ),
    _PlaceSpec(
      slug: 'citywell-opd-registration',
      name: 'CityWell OPD Registration Desk',
      categorySlug: 'healthcare_labs',
      serviceType: 'diagnostic_registration',
      addressArea: 'Civic Health Center',
      city: 'New Delhi',
      description:
          'Outpatient registration and lab token counter with digital slips.',
      operatingHours: '08:00 AM – 07:00 PM',
      profile: _PlaceProfile.moderate,
      baseWaitMinutes: 11,
      hourlyProfile: [14, 16, 14, 11, 8, 6, 5, 7, 9, 10, 8, 6],
    ),

    // 3. Banking service counters
    _PlaceSpec(
      slug: 'janseva-national-main-teller',
      name: 'JanSeva National Bank — Main Teller',
      categorySlug: 'banking_counters',
      serviceType: 'retail_teller_desk',
      addressArea: 'Connaught Arcade',
      city: 'New Delhi',
      description:
          'Full-service cash deposit, cheque clearing, and passbook counter.',
      operatingHours: '10:00 AM – 04:30 PM',
      profile: _PlaceProfile.busy,
      baseWaitMinutes: 22,
      hourlyProfile: [12, 18, 25, 27, 21, 15, 11, 14, 16, 12, 8, 6],
    ),
    _PlaceSpec(
      slug: 'janseva-digital-express-branch',
      name: 'JanSeva Digital Express Branch',
      categorySlug: 'banking_counters',
      serviceType: 'retail_teller_desk',
      addressArea: 'Barakhamba Lane',
      city: 'New Delhi',
      description:
          'Comparable teller and KYC desk equipped with assisted self-service kiosks.',
      operatingHours: '09:30 AM – 05:00 PM',
      profile: _PlaceProfile.quiet,
      baseWaitMinutes: 5,
      hourlyProfile: [4, 6, 8, 7, 5, 4, 3, 4, 5, 4, 3, 3],
    ),
    _PlaceSpec(
      slug: 'indraprastha-coop-counter',
      name: 'IndraPrastha Co-op Counter',
      categorySlug: 'banking_counters',
      serviceType: 'retail_teller_desk',
      addressArea: 'Market Square East',
      city: 'New Delhi',
      description:
          'Neighborhood banking desk with recent crowd taps (no timed waits recorded yet).',
      operatingHours: '10:00 AM – 04:00 PM',
      profile: _PlaceProfile.crowdOnly,
      baseWaitMinutes: 0,
      hourlyProfile: [],
    ),

    // 4. Government and public services
    _PlaceSpec(
      slug: 'central-citizen-seva-kendra',
      name: 'Central Citizen Seva Kendra',
      categorySlug: 'government_services',
      serviceType: 'citizen_document_desk',
      addressArea: 'District Civic Complex',
      city: 'New Delhi',
      description:
          'Aadhaar update, address verification, and certificate issuance counter.',
      operatingHours: '09:30 AM – 05:30 PM',
      profile: _PlaceProfile.busy,
      baseWaitMinutes: 28,
      hourlyProfile: [16, 26, 32, 30, 24, 19, 14, 12, 10, 8, 7, 6],
    ),
    _PlaceSpec(
      slug: 'south-zone-egovernance-hub',
      name: 'South Zone e-Governance Hub',
      categorySlug: 'government_services',
      serviceType: 'citizen_document_desk',
      addressArea: 'Community Center Block B',
      city: 'New Delhi',
      description:
          'Comparable civic document and ID verification facility with shorter queues.',
      operatingHours: '09:30 AM – 05:30 PM',
      profile: _PlaceProfile.quiet,
      baseWaitMinutes: 6,
      hourlyProfile: [5, 7, 9, 8, 6, 5, 4, 4, 5, 4, 4, 3],
    ),
    _PlaceSpec(
      slug: 'municipal-verification-counter-4',
      name: 'Municipal Verification Counter 4',
      categorySlug: 'government_services',
      serviceType: 'citizen_document_desk',
      addressArea: 'Old Town Secretariat',
      city: 'New Delhi',
      description:
          'Property and civic verification desk whose latest reports are older than 90 minutes.',
      operatingHours: '09:30 AM – 05:00 PM',
      profile: _PlaceProfile.stale,
      baseWaitMinutes: 14,
      hourlyProfile: [10, 14, 18, 16, 13, 10, 9, 8, 8, 7, 6, 6],
    ),

    // 5. Transport ticket counters
    _PlaceSpec(
      slug: 'central-metro-concourse-gate-2',
      name: 'Central Metro Concourse Gate 2',
      categorySlug: 'transport_counters',
      serviceType: 'transit_ticket_desk',
      addressArea: 'Rajiv Metro Interchange',
      city: 'New Delhi',
      description:
          'Primary smart-card top-up and paper token window at peak commuter gate.',
      operatingHours: '06:00 AM – 11:00 PM',
      profile: _PlaceProfile.busy,
      baseWaitMinutes: 15,
      hourlyProfile: [16, 18, 13, 9, 8, 7, 7, 9, 14, 21, 19, 11],
    ),
    _PlaceSpec(
      slug: 'south-ring-feeder-ticket-booth',
      name: 'South Ring Feeder Ticket Booth',
      categorySlug: 'transport_counters',
      serviceType: 'transit_ticket_desk',
      addressArea: 'Mandi Station Exit B',
      city: 'New Delhi',
      description:
          'Comparable metro card recharge and commuter pass desk near Exit B.',
      operatingHours: '06:00 AM – 11:00 PM',
      profile: _PlaceProfile.quiet,
      baseWaitMinutes: 3,
      hourlyProfile: [4, 5, 3, 2, 2, 2, 2, 3, 4, 5, 4, 3],
    ),
    _PlaceSpec(
      slug: 'interstate-terminal-counter-a',
      name: 'Interstate Terminal Counter A',
      categorySlug: 'transport_counters',
      serviceType: 'transit_ticket_desk',
      addressArea: 'East Bus Bay',
      city: 'New Delhi',
      description:
          'Regional transit ticket and pass window serving east corridor routes.',
      operatingHours: '05:30 AM – 11:30 PM',
      profile: _PlaceProfile.moderate,
      baseWaitMinutes: 8,
      hourlyProfile: [9, 11, 8, 6, 5, 5, 6, 7, 9, 12, 11, 7],
    ),

    // 6. Retail checkout
    _PlaceSpec(
      slug: 'freshbasket-hypermarket-main',
      name: 'FreshBasket Hypermarket — Main Lanes',
      categorySlug: 'retail_checkout',
      serviceType: 'grocery_express_checkout',
      addressArea: 'South Mall Atrium',
      city: 'New Delhi',
      description:
          'Main supermarket checkout bank experiencing evening and weekend surges.',
      operatingHours: '08:00 AM – 10:30 PM',
      profile: _PlaceProfile.busy,
      baseWaitMinutes: 17,
      hourlyProfile: [5, 6, 9, 11, 10, 8, 8, 11, 15, 22, 24, 16],
    ),
    _PlaceSpec(
      slug: 'freshbasket-neighborhood-express',
      name: 'FreshBasket Neighborhood Express',
      categorySlug: 'retail_checkout',
      serviceType: 'grocery_express_checkout',
      addressArea: 'Parkview Lane',
      city: 'New Delhi',
      description:
          'Comparable express grocery billing counter 300m away with rapid lanes.',
      operatingHours: '07:30 AM – 10:30 PM',
      profile: _PlaceProfile.quiet,
      baseWaitMinutes: 3,
      hourlyProfile: [2, 2, 3, 4, 3, 2, 2, 3, 4, 5, 5, 3],
    ),
    _PlaceSpec(
      slug: 'dailymart-self-assist-counter',
      name: 'DailyMart Self-Assist & Counter',
      categorySlug: 'retail_checkout',
      serviceType: 'grocery_express_checkout',
      addressArea: 'Metro Plaza Level 1',
      city: 'New Delhi',
      description:
          'Hybrid scan-and-pay retail checkout with moderated queue times.',
      operatingHours: '08:00 AM – 10:00 PM',
      profile: _PlaceProfile.moderate,
      baseWaitMinutes: 7,
      hourlyProfile: [3, 4, 5, 6, 5, 4, 5, 6, 8, 11, 10, 7],
    ),
  ];

  /// Seeds demo categories, places, and sample reports without duplicating data.
  ///
  /// Returns a map summarizing inserted counts.
  Future<Map<String, int>> seedIfNeeded(
    Session session, {
    DateTime? now,
  }) async {
    final referenceNow = (now ?? DateTime.now()).toUtc();
    var categoriesInserted = 0;
    var placesInserted = 0;
    var reportsInserted = 0;

    final categoryIdBySlug = <String, int>{};

    for (final spec in _categories) {
      var existing = await Category.db.findFirstRow(
        session,
        where: (t) => t.slug.equals(spec.slug),
      );
      if (existing == null) {
        existing = await Category.db.insertRow(
          session,
          Category(
            slug: spec.slug,
            name: spec.name,
            hindiName: spec.hindiName,
            description: spec.description,
            iconKey: spec.iconKey,
            sortOrder: spec.sortOrder,
          ),
        );
        categoriesInserted++;
      }
      categoryIdBySlug[spec.slug] = existing.id!;
    }

    for (final spec in _places) {
      final categoryId = categoryIdBySlug[spec.categorySlug]!;
      var place = await Place.db.findFirstRow(
        session,
        where: (t) => t.slug.equals(spec.slug),
      );
      if (place == null) {
        place = await Place.db.insertRow(
          session,
          Place(
            slug: spec.slug,
            name: spec.name,
            categoryId: categoryId,
            serviceType: spec.serviceType,
            addressArea: spec.addressArea,
            city: spec.city,
            description: spec.description,
            operatingHours: spec.operatingHours,
            isDemoData: true,
            createdAt: referenceNow.subtract(const Duration(days: 7)),
          ),
        );
        placesInserted++;
      }

      final existingDemoReports = await QueueReport.db.count(
        session,
        where: (t) => t.placeId.equals(place!.id!) & t.isDemoData.equals(true),
      );
      if (existingDemoReports == 0) {
        final sampleReports = _buildSampleReportsForPlace(
          placeId: place.id!,
          spec: spec,
          referenceNow: referenceNow,
        );
        for (final report in sampleReports) {
          await QueueReport.db.insertRow(session, report);
          reportsInserted++;
        }
      }
    }

    return {
      'categoriesInserted': categoriesInserted,
      'placesInserted': placesInserted,
      'reportsInserted': reportsInserted,
    };
  }

  /// Adds explicitly requested, fictional recent samples for the demo venues.
  /// Existing recent samples are left alone so repeated clicks do not duplicate them.
  Future<int> refreshRecentSamples(Session session, {DateTime? now}) async {
    final timestamp = (now ?? DateTime.now()).toUtc();
    var inserted = 0;
    for (final spec in _places) {
      if (spec.profile == _PlaceProfile.stale ||
          spec.profile == _PlaceProfile.crowdOnly) {
        continue;
      }
      final place = await Place.db.findFirstRow(
        session,
        where: (t) => t.slug.equals(spec.slug) & t.isDemoData.equals(true),
      );
      if (place == null) continue;
      final recent = await QueueReport.db.findFirstRow(
        session,
        where: (t) => t.placeId.equals(place.id!) & t.isDemoData.equals(true),
        orderBy: (t) => t.reportedAt.desc(),
      );
      if (recent != null &&
          timestamp.difference(recent.reportedAt).inMinutes < 90) {
        continue;
      }
      final minutes = spec.baseWaitMinutes;
      await QueueReport.db.insertRow(
        session,
        QueueReport(
          placeId: place.id!,
          crowdLevel: _crowdForSampleWait(minutes),
          waitMinutes: minutes,
          hasMeasuredWait: true,
          source: ReportSource.demoSeed,
          isDemoData: true,
          note: 'Refreshed fictional demo sample',
          reportedAt: timestamp,
        ),
      );
      inserted++;
    }
    return inserted;
  }

  List<QueueReport> _buildSampleReportsForPlace({
    required int placeId,
    required _PlaceSpec spec,
    required DateTime referenceNow,
  }) {
    final reports = <QueueReport>[];

    // 1. Historical samples across past 2 days for IST hours 9..20 (when available).
    if (spec.hourlyProfile.length == 12) {
      const istOffset = Duration(minutes: 330);
      final istNow = referenceNow.add(istOffset);
      final baseDayUtc = DateTime.utc(istNow.year, istNow.month, istNow.day);

      for (var dayOffset = 1; dayOffset <= 2; dayOffset++) {
        for (var idx = 0; idx < spec.hourlyProfile.length; idx++) {
          final hour = 9 + idx;
          final rawMinutes = spec.hourlyProfile[idx];
          final variance = dayOffset == 1 ? 0 : (idx.isEven ? 1 : -1);
          final waitMinutes = (rawMinutes + variance).clamp(1, 60);
          final istStamp = baseDayUtc
              .subtract(Duration(days: dayOffset))
              .add(Duration(hours: hour, minutes: 20));
          final utcStamp = istStamp.subtract(istOffset);

          reports.add(
            QueueReport(
              placeId: placeId,
              crowdLevel: _crowdForSampleWait(waitMinutes),
              waitMinutes: waitMinutes,
              hasMeasuredWait: true,
              source: ReportSource.demoSeed,
              isDemoData: true,
              note: 'Historical sample observation',
              reportedAt: utcStamp,
            ),
          );
        }
      }
    }

    // 2. Recent live window observations customized per profile.
    switch (spec.profile) {
      case _PlaceProfile.busy:
        final offsets = [6, 17, 34, 52];
        final deltas = [1, -2, 2, -1];
        for (var i = 0; i < offsets.length; i++) {
          final wait = (spec.baseWaitMinutes + deltas[i]).clamp(8, 60);
          reports.add(
            QueueReport(
              placeId: placeId,
              crowdLevel: CrowdLevel.longQueue,
              waitMinutes: wait,
              hasMeasuredWait: true,
              source: ReportSource.demoSeed,
              isDemoData: true,
              note: 'Sample timed report (demo data)',
              reportedAt: referenceNow.subtract(Duration(minutes: offsets[i])),
            ),
          );
        }
      case _PlaceProfile.moderate:
        final offsets = [9, 24, 47];
        final deltas = [0, 1, -1];
        for (var i = 0; i < offsets.length; i++) {
          final wait = (spec.baseWaitMinutes + deltas[i]).clamp(4, 25);
          reports.add(
            QueueReport(
              placeId: placeId,
              crowdLevel: CrowdLevel.shortQueue,
              waitMinutes: wait,
              hasMeasuredWait: true,
              source: ReportSource.demoSeed,
              isDemoData: true,
              note: 'Sample timed report (demo data)',
              reportedAt: referenceNow.subtract(Duration(minutes: offsets[i])),
            ),
          );
        }
      case _PlaceProfile.quiet:
        final offsets = [4, 19, 39];
        final deltas = [0, 1, -1];
        for (var i = 0; i < offsets.length; i++) {
          final wait = (spec.baseWaitMinutes + deltas[i]).clamp(1, 10);
          reports.add(
            QueueReport(
              placeId: placeId,
              crowdLevel: wait <= 3
                  ? CrowdLevel.noQueue
                  : CrowdLevel.shortQueue,
              waitMinutes: wait,
              hasMeasuredWait: true,
              source: ReportSource.demoSeed,
              isDemoData: true,
              note: 'Sample timed report (demo data)',
              reportedAt: referenceNow.subtract(Duration(minutes: offsets[i])),
            ),
          );
        }
      case _PlaceProfile.crowdOnly:
        const levels = [
          CrowdLevel.shortQueue,
          CrowdLevel.longQueue,
          CrowdLevel.shortQueue,
        ];
        const offsets = [8, 22, 41];
        for (var i = 0; i < levels.length; i++) {
          reports.add(
            QueueReport(
              placeId: placeId,
              crowdLevel: levels[i],
              waitMinutes: null,
              hasMeasuredWait: false,
              source: ReportSource.demoSeed,
              isDemoData: true,
              note: 'Sample crowd-only tap without wait minutes (demo data)',
              reportedAt: referenceNow.subtract(Duration(minutes: offsets[i])),
            ),
          );
        }
      case _PlaceProfile.stale:
        const offsetsHours = [4, 5, 6];
        for (var i = 0; i < offsetsHours.length; i++) {
          final wait = (spec.baseWaitMinutes + i).clamp(5, 30);
          reports.add(
            QueueReport(
              placeId: placeId,
              crowdLevel: CrowdLevel.shortQueue,
              waitMinutes: wait,
              hasMeasuredWait: true,
              source: ReportSource.demoSeed,
              isDemoData: true,
              note: 'Older sample observation outside 90m freshness window',
              reportedAt: referenceNow.subtract(
                Duration(hours: offsetsHours[i]),
              ),
            ),
          );
        }
    }

    return reports;
  }

  CrowdLevel _crowdForSampleWait(int minutes) {
    if (minutes <= 3) return CrowdLevel.noQueue;
    if (minutes <= 12) return CrowdLevel.shortQueue;
    return CrowdLevel.longQueue;
  }
}
