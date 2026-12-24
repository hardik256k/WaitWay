import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitway_client/waitway_client.dart';

import '../services/waitway_api.dart';
import '../theme/waitway_theme.dart';
import '../widgets/historical_wait_chart.dart';
import '../widgets/live_wait_counter.dart';
import '../widgets/smart_visit_journey.dart';
import '../widgets/queue_timer_sheet.dart';
import '../widgets/quick_report_sheet.dart';
import '../widgets/status_badges.dart';

/// Place Detail page with live estimate, quick report, queue timer,
/// comparable alternatives, historical chart, and recent report activity.
class PlaceDetailScreen extends StatefulWidget {
  final WaitWayApi api;
  final int placeId;
  final VoidCallback onBack;
  final ValueChanged<int> onOpenPlace;
  final ValueChanged<int> onOpenStaffDemoForPlace;

  const PlaceDetailScreen({
    super.key,
    required this.api,
    required this.placeId,
    required this.onBack,
    required this.onOpenPlace,
    required this.onOpenStaffDemoForPlace,
  });

  @override
  State<PlaceDetailScreen> createState() => _PlaceDetailScreenState();
}

class _PlaceDetailScreenState extends State<PlaceDetailScreen> {
  late Future<PlaceDetail?> _detailFuture;
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    _load();
    _poll = Timer.periodic(const Duration(seconds: 45), (_) {
      if (mounted) _refresh();
    });
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant PlaceDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.placeId != oldWidget.placeId) {
      _load();
    }
  }

  void _load() {
    _detailFuture = widget.api.getPlaceDetails(widget.placeId);
  }

  void _refresh() {
    setState(_load);
  }

  Future<void> _openQuickReport(Place place) async {
    final updated = await showQuickReportModal(
      context: context,
      api: widget.api,
      place: place,
    );
    if (updated != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            updated.estimatedMinutes != null
                ? 'Report saved! Live estimate updated to ~${updated.estimatedMinutes} min.'
                : 'Crowd report saved! Crowd badge updated.',
          ),
        ),
      );
      _refresh();
    }
  }

  Future<void> _openQueueTimer(Place place) async {
    final updated = await showQueueTimerModal(
      context: context,
      api: widget.api,
      place: place,
    );
    if (updated != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            updated.estimatedMinutes != null
                ? 'Timed wait saved! Live estimate is now ~${updated.estimatedMinutes} min.'
                : 'Timed wait saved to PostgreSQL!',
          ),
        ),
      );
      _refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PlaceDetail?>(
      key: ValueKey(widget.placeId),
      future: _detailFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: WaitWayTheme.rosePrimary),
          );
        }
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.error_outline_rounded,
                  color: WaitWayTheme.coralBusy,
                  size: 40,
                ),
                const SizedBox(height: 12),
                Text('Failed to load details: ${snapshot.error}'),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: _refresh,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final detail = snapshot.data;
        if (detail == null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Location not found.'),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: widget.onBack,
                  child: const Text('Go back'),
                ),
              ],
            ),
          );
        }

        final summary = detail.summary;
        final place = summary.place;
        final category = summary.category;
        final estimate = summary.estimate;

        return RefreshIndicator(
          color: WaitWayTheme.rosePrimary,
          onRefresh: () async => _refresh(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 56),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1120),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          TextButton.icon(
                            onPressed: widget.onBack,
                            icon: const Icon(Icons.arrow_back_rounded),
                            label: const Text('Back'),
                            style: TextButton.styleFrom(
                              foregroundColor: WaitWayTheme.softText,
                            ),
                          ),
                          const Spacer(),
                          OutlinedButton.icon(
                            onPressed: () =>
                                widget.onOpenStaffDemoForPlace(place.id!),
                            icon: const Icon(
                              Icons.storefront_rounded,
                              size: 16,
                            ),
                            label: const Text('Staff Demo Update'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _PlaceHeroEstimateCard(
                        place: place,
                        category: category,
                        estimate: estimate,
                        onQuickReport: () => _openQuickReport(place),
                        onQueueTimer: () => _openQueueTimer(place),
                      ),
                      const SizedBox(height: 24),
                      SmartVisitJourney(
                        key: ValueKey(place.id),
                        history: detail.historicalSummary,
                        onSearch: widget.onBack,
                        onReport: () => _openQuickReport(place),
                      ),
                      const SizedBox(height: 24),
                      _AlternativesSection(
                        alternatives: detail.alternatives,
                        estimate: estimate,
                        onOpenPlace: widget.onOpenPlace,
                      ),
                      const SizedBox(height: 24),
                      HistoricalWaitChartSection(
                        summary: detail.historicalSummary,
                      ),
                      const SizedBox(height: 24),
                      _RecentActivitySection(reports: detail.recentReports),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _PlaceHeroEstimateCard extends StatelessWidget {
  final Place place;
  final Category category;
  final WaitEstimate estimate;
  final VoidCallback onQuickReport;
  final VoidCallback onQueueTimer;

  const _PlaceHeroEstimateCard({
    required this.place,
    required this.category,
    required this.estimate,
    required this.onQuickReport,
    required this.onQueueTimer,
  });

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 820;
    final catColor = WaitWayTheme.accentForCategory(category.slug);
    final waitColor = WaitWayTheme.colorForEstimate(estimate);

    final infoColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
              decoration: BoxDecoration(
                color: catColor.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    WaitWayTheme.iconForCategory(category.iconKey),
                    size: 15,
                    color: catColor,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    category.name,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: catColor,
                    ),
                  ),
                ],
              ),
            ),
            DemoDataBadge(
              isDemoPlace: place.isDemoData,
              hasLiveUserReports: estimate.hasLiveUserReports,
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          place.name,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            fontSize: isWide ? 32 : 26,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 16,
          runSpacing: 6,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: WaitWayTheme.slateMuted,
                ),
                const SizedBox(width: 5),
                Text(
                  '${place.addressArea}, ${place.city}',
                  style: const TextStyle(color: WaitWayTheme.softText),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.access_time_rounded,
                  size: 16,
                  color: WaitWayTheme.slateMuted,
                ),
                const SizedBox(width: 5),
                Text(
                  place.operatingHours,
                  style: const TextStyle(color: WaitWayTheme.softText),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          place.description,
          style: const TextStyle(
            fontSize: 14,
            color: WaitWayTheme.slateMuted,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              onPressed: onQuickReport,
              icon: const Icon(Icons.touch_app_rounded),
              label: const Text('Quick Report'),
            ),
            OutlinedButton.icon(
              onPressed: onQueueTimer,
              icon: const Icon(
                Icons.timer_rounded,
                color: WaitWayTheme.roseAccent,
              ),
              label: const Text('Queue Timer'),
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: WaitWayTheme.roseAccent.withValues(alpha: 0.55),
                ),
              ),
            ),
          ],
        ),
      ],
    );

    final estimateBox = Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: WaitWayTheme.charcoalSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: waitColor.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CURRENT ESTIMATED WAIT',
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 0.9,
              fontWeight: FontWeight.w700,
              color: WaitWayTheme.slateMuted,
            ),
          ),
          const SizedBox(height: 10),
          LiveWaitCounter(
            estimate: estimate,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: 40,
              color: waitColor,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          if (estimate.status == EstimateStatus.available &&
              estimate.minMinutes != null &&
              estimate.maxMinutes != null) ...[
            const SizedBox(height: 4),
            Text(
              'Observed range: ${estimate.minMinutes}–${estimate.maxMinutes} min',
              style: const TextStyle(
                fontSize: 12.5,
                color: WaitWayTheme.softText,
                fontWeight: FontWeight.w600,
              ),
            ),
          ] else if (estimate.status == EstimateStatus.stale) ...[
            const SizedBox(height: 4),
            const Text(
              'Reports are older than 90 min — wait marked unknown.',
              style: TextStyle(
                fontSize: 12.5,
                color: WaitWayTheme.amberModerate,
                fontWeight: FontWeight.w600,
              ),
            ),
          ] else if (estimate.crowdOnlyReportCount > 0) ...[
            const SizedBox(height: 4),
            const Text(
              'Crowd taps only — no timed wait minutes recorded yet.',
              style: TextStyle(
                fontSize: 12.5,
                color: WaitWayTheme.roseAccent,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const SizedBox(height: 14),
          CrowdBadge(level: estimate.latestCrowdLevel, showHindi: true),
          const SizedBox(height: 14),
          const Divider(height: 1, color: WaitWayTheme.subtleBorder),
          const SizedBox(height: 12),
          Text(
            estimate.confidenceLabel,
            style: const TextStyle(
              fontSize: 12.5,
              color: WaitWayTheme.softText,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Freshness: ${estimate.freshnessLabel} · ${estimate.allTimeReportCount} total reports',
            style: const TextStyle(
              fontSize: 12,
              color: WaitWayTheme.slateMuted,
            ),
          ),
        ],
      ),
    );

    return Container(
      padding: EdgeInsets.all(isWide ? 28 : 20),
      decoration: BoxDecoration(
        color: WaitWayTheme.cardSurface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: WaitWayTheme.glassBorder),
      ),
      child: isWide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: infoColumn),
                const SizedBox(width: 24),
                Expanded(flex: 4, child: estimateBox),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                infoColumn,
                const SizedBox(height: 22),
                estimateBox,
              ],
            ),
    );
  }
}

class _AlternativesSection extends StatelessWidget {
  final List<SmartAlternative> alternatives;
  final WaitEstimate estimate;
  final ValueChanged<int> onOpenPlace;

  const _AlternativesSection({
    required this.alternatives,
    required this.estimate,
    required this.onOpenPlace,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: WaitWayTheme.cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: WaitWayTheme.glassBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.alt_route_rounded,
                color: WaitWayTheme.rosePrimary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Smart Comparable Alternatives',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Places in the same sector offering the same service with a shorter recent wait.',
            style: TextStyle(fontSize: 13, color: WaitWayTheme.slateMuted),
          ),
          const SizedBox(height: 16),
          if (alternatives.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: WaitWayTheme.charcoalSurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: WaitWayTheme.subtleBorder),
              ),
              child: Text(
                estimate.status == EstimateStatus.available &&
                        (estimate.estimatedMinutes ?? 99) <= 6
                    ? 'Good news — this is already among the fastest comparable counters right now.'
                    : 'No comparable locations in this category currently report a verified lower wait.',
                style: const TextStyle(
                  fontSize: 13.5,
                  color: WaitWayTheme.softText,
                ),
              ),
            )
          else
            Column(
              children: alternatives.map((alt) {
                final altPlace = alt.placeSummary.place;
                final altEst = alt.placeSummary.estimate;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => onOpenPlace(altPlace.id!),
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: WaitWayTheme.charcoalSurface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: WaitWayTheme.roseSoft.withValues(
                              alpha: 0.35,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          altPlace.name,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleMedium,
                                        ),
                                      ),
                                      if (alt.minutesSaved > 0)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: WaitWayTheme.roseSoft
                                                .withValues(alpha: 0.14),
                                            borderRadius: BorderRadius.circular(
                                              999,
                                            ),
                                          ),
                                          child: Text(
                                            'Save ~${alt.minutesSaved} min',
                                            style: const TextStyle(
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w700,
                                              color: WaitWayTheme.roseSoft,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    altPlace.addressArea,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: WaitWayTheme.slateMuted,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    alt.reason,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: WaitWayTheme.softText,
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                WaitEstimatePill(
                                  estimate: altEst,
                                  compact: true,
                                ),
                                const SizedBox(height: 8),
                                const Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 18,
                                  color: WaitWayTheme.rosePrimary,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}

class _RecentActivitySection extends StatelessWidget {
  final List<QueueReport> reports;

  const _RecentActivitySection({required this.reports});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: WaitWayTheme.cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: WaitWayTheme.glassBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.history_rounded,
                color: WaitWayTheme.roseAccent,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Recent Report Activity',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (reports.isEmpty)
            const Text(
              'No reports recorded yet for this location.',
              style: TextStyle(color: WaitWayTheme.slateMuted),
            )
          else
            Column(
              children: reports.map((report) {
                final ageText = _relativeTime(report.reportedAt);
                final waitLabel =
                    report.hasMeasuredWait && report.waitMinutes != null
                    ? '${report.waitMinutes} min'
                    : 'Crowd-only (no minutes)';
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: WaitWayTheme.charcoalSurface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: WaitWayTheme.subtleBorder),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                CrowdBadge(level: report.crowdLevel),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.06),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    WaitWayTheme.sourceLabel(report.source),
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: WaitWayTheme.softText,
                                    ),
                                  ),
                                ),
                                if (report.isDemoData)
                                  const Text(
                                    'Demo',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: WaitWayTheme.roseAccent,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                              ],
                            ),
                            if (report.note != null &&
                                report.note!.trim().isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Text(
                                report.note!,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: WaitWayTheme.slateMuted,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            waitLabel,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: report.hasMeasuredWait
                                  ? WaitWayTheme.roseSoft
                                  : WaitWayTheme.slateMuted,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            ageText,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: WaitWayTheme.slateMuted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }

  String _relativeTime(DateTime timestamp) {
    final diff = DateTime.now().toUtc().difference(timestamp.toUtc());
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
