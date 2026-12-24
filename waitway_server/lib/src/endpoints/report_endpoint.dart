import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/wait_estimation_service.dart';

/// Endpoint for submitting crowd/timer/staff reports and querying estimates.
class ReportEndpoint extends Endpoint {
  final WaitEstimationService _estimationService =
      const WaitEstimationService();

  /// Submits a one-tap quick report (`noQueue`, `shortQueue`, or `longQueue`)
  /// with optional [observedMinutes].
  ///
  /// When [observedMinutes] is omitted, `hasMeasuredWait` remains `false` so
  /// crowd level alone is never converted into an estimated wait time.
  Future<WaitEstimate> submitQuickReport(
    Session session,
    int placeId,
    CrowdLevel crowdLevel, {
    int? observedMinutes,
    String? note,
  }) async {
    await _requirePlace(session, placeId);
    if (observedMinutes != null) {
      _validateWaitMinutes(observedMinutes);
    }

    final now = DateTime.now().toUtc();
    final trimmedNote = _normalizeNote(note);

    await QueueReport.db.insertRow(
      session,
      QueueReport(
        placeId: placeId,
        crowdLevel: crowdLevel,
        waitMinutes: observedMinutes,
        hasMeasuredWait: observedMinutes != null,
        source: ReportSource.quickReport,
        isDemoData: false,
        note: trimmedNote,
        reportedAt: now,
      ),
    );

    return getWaitEstimate(session, placeId);
  }

  /// Submits a visitor-confirmed stopwatch queue timer observation.
  Future<WaitEstimate> submitTimedReport(
    Session session,
    int placeId,
    int elapsedSeconds,
    CrowdLevel crowdLevel, {
    String? note,
  }) async {
    await _requirePlace(session, placeId);
    if (elapsedSeconds < 0) {
      throw ArgumentError.value(
        elapsedSeconds,
        'elapsedSeconds',
        'Elapsed seconds cannot be negative.',
      );
    }

    final minutes = (elapsedSeconds / 60.0).round().clamp(
      0,
      WaitEstimationService.maxReportMinutesAllowed,
    );
    final now = DateTime.now().toUtc();
    final trimmedNote = _normalizeNote(note);

    await QueueReport.db.insertRow(
      session,
      QueueReport(
        placeId: placeId,
        crowdLevel: crowdLevel,
        waitMinutes: minutes,
        hasMeasuredWait: true,
        source: ReportSource.queueTimer,
        isDemoData: false,
        note: trimmedNote ?? 'Timed via WaitWay Queue Timer',
        reportedAt: now,
      ),
    );

    return getWaitEstimate(session, placeId);
  }

  /// Submits a demonstration staff update with explicit wait minutes and crowd.
  Future<WaitEstimate> submitStaffUpdate(
    Session session,
    int placeId,
    CrowdLevel crowdLevel,
    int estimatedWaitMinutes, {
    String? note,
  }) async {
    await _requirePlace(session, placeId);
    _validateWaitMinutes(estimatedWaitMinutes);

    final now = DateTime.now().toUtc();
    final trimmedNote = _normalizeNote(note);

    await QueueReport.db.insertRow(
      session,
      QueueReport(
        placeId: placeId,
        crowdLevel: crowdLevel,
        waitMinutes: estimatedWaitMinutes,
        hasMeasuredWait: true,
        source: ReportSource.staffUpdate,
        isDemoData: false,
        note: trimmedNote ?? 'Submitted via Staff Demo View',
        reportedAt: now,
      ),
    );

    return getWaitEstimate(session, placeId);
  }

  /// Calculates the current [WaitEstimate] for [placeId].
  Future<WaitEstimate> getWaitEstimate(Session session, int placeId) async {
    await _requirePlace(session, placeId);
    final reports = await QueueReport.db.find(
      session,
      where: (t) => t.placeId.equals(placeId),
      orderBy: (t) => t.reportedAt.desc(),
    );
    return _estimationService.calculateEstimate(
      placeId: placeId,
      reports: reports,
    );
  }

  /// Retrieves the historical hourly profile and best-time recommendation.
  Future<HistoricalSummary> getHistoricalSummary(
    Session session,
    int placeId, {
    int? timezoneOffsetMinutes,
  }) async {
    await _requirePlace(session, placeId);
    final reports = await QueueReport.db.find(
      session,
      where: (t) => t.placeId.equals(placeId),
      orderBy: (t) => t.reportedAt.desc(),
    );
    return _estimationService.calculateHistoricalSummary(
      placeId: placeId,
      reports: reports,
      timezoneOffsetMinutes: timezoneOffsetMinutes ?? 330,
    );
  }

  /// Retrieves the most recent [QueueReport] records for [placeId].
  Future<List<QueueReport>> getRecentReports(
    Session session,
    int placeId, {
    int? limit,
  }) async {
    await _requirePlace(session, placeId);
    final safeLimit = (limit ?? 15).clamp(1, 50);
    return QueueReport.db.find(
      session,
      where: (t) => t.placeId.equals(placeId),
      orderBy: (t) => t.reportedAt.desc(),
      limit: safeLimit,
    );
  }

  Future<Place> _requirePlace(Session session, int placeId) async {
    final place = await Place.db.findById(session, placeId);
    if (place == null) {
      throw ArgumentError.value(placeId, 'placeId', 'Place not found.');
    }
    return place;
  }

  void _validateWaitMinutes(int minutes) {
    if (minutes < 0 ||
        minutes > WaitEstimationService.maxReportMinutesAllowed) {
      throw ArgumentError.value(
        minutes,
        'waitMinutes',
        'Wait minutes must be between 0 and ${WaitEstimationService.maxReportMinutesAllowed}.',
      );
    }
  }

  String? _normalizeNote(String? note) {
    final trimmed = note?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    if (trimmed.length <= 180) return trimmed;
    return trimmed.substring(0, 180);
  }
}
