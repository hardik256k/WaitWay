import 'dart:math';

import '../generated/protocol.dart';

/// Pure business logic for queue wait estimation, freshness checks,
/// historical profiling, and comparable alternative recommendations.
class WaitEstimationService {
  /// Reports older than 90 minutes are treated as stale for live estimates.
  static const Duration activeFreshnessWindow = Duration(minutes: 90);

  /// Recency exponential decay half-life in minutes.
  static const double recencyHalfLifeMinutes = 25.0;

  /// Minimum measured observations required for historical window advice.
  static const int minHistoricalObservations = 6;

  /// Minimum distinct hours-of-day required for historical window advice.
  static const int minHistoricalDistinctHours = 3;

  /// Upper bound sanity check for submitted wait durations in minutes.
  static const int maxReportMinutesAllowed = 240;

  const WaitEstimationService();

  /// Computes a [WaitEstimate] for [placeId] using [reports] relative to [now].
  ///
  /// Crowd-only reports never produce a numeric [WaitEstimate.estimatedMinutes].
  /// When all reports are older than [activeFreshnessWindow], the estimate is
  /// marked [EstimateStatus.stale] with `estimatedMinutes == null`.
  WaitEstimate calculateEstimate({
    required int placeId,
    required List<QueueReport> reports,
    DateTime? now,
  }) {
    final referenceTime = (now ?? DateTime.now()).toUtc();
    final sorted = List<QueueReport>.from(reports)
      ..sort((a, b) => b.reportedAt.compareTo(a.reportedAt));

    final hasDemoData = sorted.any((r) => r.isDemoData);
    final hasLiveUserReports = sorted.any((r) => !r.isDemoData);
    final allTimeCount = sorted.length;

    if (sorted.isEmpty) {
      return WaitEstimate(
        placeId: placeId,
        status: EstimateStatus.insufficientData,
        estimatedMinutes: null,
        minMinutes: null,
        maxMinutes: null,
        latestCrowdLevel: null,
        measuredReportCount: 0,
        crowdOnlyReportCount: 0,
        recentReportCount: 0,
        allTimeReportCount: 0,
        lastReportedAt: null,
        lastMeasuredAt: null,
        freshnessMinutes: null,
        freshnessLabel: 'No reports yet',
        confidenceLabel: 'Insufficient data · Be the first to report',
        hasDemoData: false,
        hasLiveUserReports: false,
      );
    }

    final latestReport = sorted.first;
    final lastReportedAt = latestReport.reportedAt;
    final latestAgeMinutes = max(
      0,
      referenceTime.difference(lastReportedAt.toUtc()).inMinutes,
    );
    final latestMeasured = sorted
        .where((r) => r.hasMeasuredWait && r.waitMinutes != null)
        .firstOrNull;

    final recentReports = sorted.where((r) {
      final diffMinutes =
          referenceTime.difference(r.reportedAt.toUtc()).inMinutes;
      return diffMinutes <= activeFreshnessWindow.inMinutes &&
          diffMinutes >= -5;
    }).toList();

    if (recentReports.isEmpty) {
      final ageText = _formatAge(latestAgeMinutes);
      return WaitEstimate(
        placeId: placeId,
        status: EstimateStatus.stale,
        estimatedMinutes: null,
        minMinutes: null,
        maxMinutes: null,
        latestCrowdLevel: null,
        measuredReportCount: 0,
        crowdOnlyReportCount: 0,
        recentReportCount: 0,
        allTimeReportCount: allTimeCount,
        lastReportedAt: lastReportedAt,
        lastMeasuredAt: latestMeasured?.reportedAt,
        freshnessMinutes: latestAgeMinutes,
        freshnessLabel: 'Stale · $ageText',
        confidenceLabel: 'Stale data · Wait unknown (last update $ageText)',
        hasDemoData: hasDemoData,
        hasLiveUserReports: hasLiveUserReports,
      );
    }

    final measuredRecent = recentReports
        .where((r) => r.hasMeasuredWait && r.waitMinutes != null)
        .toList();
    final crowdOnlyCount = recentReports.length - measuredRecent.length;
    final latestCrowd = recentReports.first.crowdLevel;
    final freshnessLabel = _formatFreshness(latestAgeMinutes);

    if (measuredRecent.isEmpty) {
      return WaitEstimate(
        placeId: placeId,
        status: EstimateStatus.insufficientData,
        estimatedMinutes: null,
        minMinutes: null,
        maxMinutes: null,
        latestCrowdLevel: latestCrowd,
        measuredReportCount: 0,
        crowdOnlyReportCount: crowdOnlyCount,
        recentReportCount: recentReports.length,
        allTimeReportCount: allTimeCount,
        lastReportedAt: lastReportedAt,
        lastMeasuredAt: latestMeasured?.reportedAt,
        freshnessMinutes: latestAgeMinutes,
        freshnessLabel: freshnessLabel,
        confidenceLabel:
            'Crowd reports only ($crowdOnlyCount recent) · No timed minutes yet',
        hasDemoData: hasDemoData,
        hasLiveUserReports: hasLiveUserReports,
      );
    }

    var weightedSum = 0.0;
    var totalWeight = 0.0;
    var minObserved = measuredRecent.first.waitMinutes!;
    var maxObserved = measuredRecent.first.waitMinutes!;

    for (final report in measuredRecent) {
      final minutes = report.waitMinutes!.clamp(0, maxReportMinutesAllowed);
      final ageMinutes = max(
        0,
        referenceTime.difference(report.reportedAt.toUtc()).inMinutes,
      ).toDouble();
      final decay = exp(-ageMinutes * ln2 / recencyHalfLifeMinutes);
      final sourceFactor = switch (report.source) {
        ReportSource.queueTimer => 1.25,
        ReportSource.staffUpdate => 1.20,
        ReportSource.quickReport => 1.0,
        ReportSource.demoSeed => 0.90,
      };
      final weight = decay * sourceFactor;

      weightedSum += minutes * weight;
      totalWeight += weight;
      if (minutes < minObserved) minObserved = minutes;
      if (minutes > maxObserved) maxObserved = minutes;
    }

    final estimated = totalWeight > 0
        ? (weightedSum / totalWeight).round().clamp(0, maxReportMinutesAllowed)
        : measuredRecent.first.waitMinutes!.clamp(0, maxReportMinutesAllowed);

    final baseConfidence = switch (measuredRecent.length) {
      >= 3 => 'High confidence · ${measuredRecent.length} timed reports',
      2 => 'Moderate confidence · 2 timed reports',
      _ => 'Early estimate · 1 timed report',
    };
    final confidenceLabel = crowdOnlyCount > 0
        ? '$baseConfidence · +$crowdOnlyCount crowd-only'
        : baseConfidence;

    return WaitEstimate(
      placeId: placeId,
      status: EstimateStatus.available,
      estimatedMinutes: estimated,
      minMinutes: minObserved,
      maxMinutes: maxObserved,
      latestCrowdLevel: latestCrowd,
      measuredReportCount: measuredRecent.length,
      crowdOnlyReportCount: crowdOnlyCount,
      recentReportCount: recentReports.length,
      allTimeReportCount: allTimeCount,
      lastReportedAt: lastReportedAt,
      lastMeasuredAt: measuredRecent.first.reportedAt,
      freshnessMinutes: latestAgeMinutes,
      freshnessLabel: freshnessLabel,
      confidenceLabel: confidenceLabel,
      hasDemoData: hasDemoData,
      hasLiveUserReports: hasLiveUserReports,
    );
  }

  /// Builds an hourly [HistoricalSummary] and best-time-to-visit window.
  ///
  /// Defaults [timezoneOffsetMinutes] to `+330` (IST) when omitted.
  HistoricalSummary calculateHistoricalSummary({
    required int placeId,
    required List<QueueReport> reports,
    int timezoneOffsetMinutes = 330,
  }) {
    final offset = Duration(minutes: timezoneOffsetMinutes);
    final includesDemoData = reports.any((r) => r.isDemoData);

    final measured = reports
        .where((r) => r.hasMeasuredWait && r.waitMinutes != null)
        .toList();

    final groupedMeasured = <int, List<QueueReport>>{};
    final groupedAll = <int, List<QueueReport>>{};

    for (final report in reports) {
      final localHour = report.reportedAt.toUtc().add(offset).hour;
      groupedAll.putIfAbsent(localHour, () => []).add(report);
      if (report.hasMeasuredWait && report.waitMinutes != null) {
        groupedMeasured.putIfAbsent(localHour, () => []).add(report);
      }
    }

    final distinctHours = groupedMeasured.length;
    final hasEnoughData =
        measured.length >= minHistoricalObservations &&
        distinctHours >= minHistoricalDistinctHours;

    var minHour = 8;
    var maxHour = 20;
    for (final hour in groupedMeasured.keys) {
      if (hour < minHour) minHour = hour;
      if (hour > maxHour) maxHour = hour;
    }

    final buckets = <HistoricalBucket>[];
    for (var hour = minHour; hour <= maxHour; hour++) {
      final hourMeasured = groupedMeasured[hour] ?? const <QueueReport>[];
      final hourAll = groupedAll[hour] ?? const <QueueReport>[];
      double? avg;
      if (hourMeasured.isNotEmpty) {
        final total = hourMeasured.fold<int>(
          0,
          (sum, r) => sum + r.waitMinutes!,
        );
        avg = double.parse((total / hourMeasured.length).toStringAsFixed(1));
      }

      buckets.add(
        HistoricalBucket(
          hourOfDay: hour,
          label: _formatShortHour(hour),
          averageMinutes: avg,
          observationCount: hourMeasured.length,
          dominantCrowdLevel: _dominantCrowd(hourAll),
        ),
      );
    }

    if (!hasEnoughData) {
      return HistoricalSummary(
        placeId: placeId,
        hasEnoughData: false,
        totalMeasuredObservations: measured.length,
        minimumRequiredObservations: minHistoricalObservations,
        buckets: buckets,
        bestWindowStartHour: null,
        bestWindowEndHour: null,
        bestWindowLabel: null,
        bestWindowAverageMinutes: null,
        peakWindowLabel: null,
        peakWindowAverageMinutes: null,
        summaryMessage:
            'Insufficient historical data (${measured.length}/$minHistoricalObservations timed reports across $distinctHours/$minHistoricalDistinctHours distinct hours).',
        includesDemoData: includesDemoData,
      );
    }

    int? bestStart;
    int? bestEnd;
    double? bestAvg;

    int? peakStart;
    int? peakEnd;
    double? peakAvg;

    final populatedBuckets = buckets
        .where((b) => b.averageMinutes != null && b.observationCount > 0)
        .toList();

    for (var i = 0; i < buckets.length - 1; i++) {
      final current = buckets[i];
      final next = buckets[i + 1];
      if (current.averageMinutes == null || next.averageMinutes == null) {
        continue;
      }
      final combinedWeight = current.observationCount + next.observationCount;
      final combinedAvg =
          ((current.averageMinutes! * current.observationCount) +
              (next.averageMinutes! * next.observationCount)) /
          combinedWeight;

      if (bestAvg == null || combinedAvg < bestAvg) {
        bestAvg = combinedAvg;
        bestStart = current.hourOfDay;
        bestEnd = (next.hourOfDay + 1) % 24;
      }
      if (peakAvg == null || combinedAvg > peakAvg) {
        peakAvg = combinedAvg;
        peakStart = current.hourOfDay;
        peakEnd = (next.hourOfDay + 1) % 24;
      }
    }

    // Fallback to single best/peak hour when no adjacent hours are populated.
    if (bestStart == null && populatedBuckets.isNotEmpty) {
      populatedBuckets.sort(
        (a, b) => a.averageMinutes!.compareTo(b.averageMinutes!),
      );
      final quietest = populatedBuckets.first;
      final busiest = populatedBuckets.last;
      bestStart = quietest.hourOfDay;
      bestEnd = (quietest.hourOfDay + 1) % 24;
      bestAvg = quietest.averageMinutes;
      peakStart = busiest.hourOfDay;
      peakEnd = (busiest.hourOfDay + 1) % 24;
      peakAvg = busiest.averageMinutes;
    }

    final bestLabel = bestStart != null && bestEnd != null
        ? '${_formatHourRange(bestStart)} – ${_formatHourRange(bestEnd)}'
        : null;
    final peakLabel = peakStart != null && peakEnd != null
        ? '${_formatHourRange(peakStart)} – ${_formatHourRange(peakEnd)}'
        : null;

    final demoNote = includesDemoData
        ? ' (includes seeded demo history)'
        : '';

    return HistoricalSummary(
      placeId: placeId,
      hasEnoughData: true,
      totalMeasuredObservations: measured.length,
      minimumRequiredObservations: minHistoricalObservations,
      buckets: buckets,
      bestWindowStartHour: bestStart,
      bestWindowEndHour: bestEnd,
      bestWindowLabel: bestLabel,
      bestWindowAverageMinutes: bestAvg?.round(),
      peakWindowLabel: peakLabel,
      peakWindowAverageMinutes: peakAvg?.round(),
      summaryMessage:
          'Historical pattern across ${measured.length} timed observations ($distinctHours hours)$demoNote.',
      includesDemoData: includesDemoData,
    );
  }

  /// Finds comparable alternatives in the same category with a lower wait.
  List<SmartAlternative> findComparableAlternatives({
    required PlaceSummary target,
    required List<PlaceSummary> allSummaries,
    int limit = 3,
  }) {
    final targetId = target.place.id;
    final targetEstimate = target.estimate;
    final targetMinutes = targetEstimate.status == EstimateStatus.available
        ? targetEstimate.estimatedMinutes
        : null;

    final candidates = allSummaries.where((candidate) {
      if (candidate.place.id == targetId) return false;
      if (candidate.place.categoryId != target.place.categoryId) return false;
      if (candidate.place.serviceType != target.place.serviceType) return false;
      if (candidate.estimate.status != EstimateStatus.available) return false;
      final candMinutes = candidate.estimate.estimatedMinutes;
      if (candMinutes == null) return false;
      if (targetMinutes != null && candMinutes >= targetMinutes) {
        return false;
      }
      return true;
    }).toList();

    candidates.sort((a, b) {
      final waitCompare = a.estimate.estimatedMinutes!.compareTo(
        b.estimate.estimatedMinutes!,
      );
      if (waitCompare != 0) return waitCompare;
      return b.estimate.measuredReportCount.compareTo(
        a.estimate.measuredReportCount,
      );
    });

    return candidates.take(limit).map((candidate) {
      final candMinutes = candidate.estimate.estimatedMinutes!;
      final saved = targetMinutes != null
          ? max(0, targetMinutes - candMinutes)
          : 0;
      final reason = targetMinutes != null
          ? 'Comparable service · ~$saved min shorter wait ($candMinutes min vs $targetMinutes min) from ${candidate.estimate.measuredReportCount} recent timed reports (${candidate.estimate.freshnessLabel}).'
          : 'Comparable service with live ~$candMinutes min wait from ${candidate.estimate.measuredReportCount} timed reports (${candidate.estimate.freshnessLabel}), while current wait here is ${targetEstimate.status == EstimateStatus.stale ? 'stale' : 'unknown'}.';

      return SmartAlternative(
        placeSummary: candidate,
        minutesSaved: saved,
        sameServiceMatch: true,
        reason: reason,
      );
    }).toList();
  }

  CrowdLevel? _dominantCrowd(List<QueueReport> reports) {
    if (reports.isEmpty) return null;
    final counts = <CrowdLevel, int>{};
    for (final report in reports) {
      counts[report.crowdLevel] = (counts[report.crowdLevel] ?? 0) + 1;
    }
    return counts.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
  }

  String _formatFreshness(int minutes) {
    if (minutes <= 0) return 'Just now';
    if (minutes < 60) return '${minutes}m ago';
    final hours = minutes ~/ 60;
    final rem = minutes % 60;
    return rem == 0 ? '${hours}h ago' : '${hours}h ${rem}m ago';
  }

  String _formatAge(int minutes) {
    if (minutes < 60) return '${minutes}m ago';
    final hours = minutes ~/ 60;
    if (hours < 24) return '${hours}h ago';
    final days = hours ~/ 24;
    return '${days}d ago';
  }

  String _formatShortHour(int hour) {
    final normalized = hour % 24;
    if (normalized == 0) return '12a';
    if (normalized < 12) return '${normalized}a';
    if (normalized == 12) return '12p';
    return '${normalized - 12}p';
  }

  String _formatHourRange(int hour) {
    final normalized = hour % 24;
    if (normalized == 0) return '12:00 AM';
    if (normalized < 12) return '$normalized:00 AM';
    if (normalized == 12) return '12:00 PM';
    return '${normalized - 12}:00 PM';
  }
}
