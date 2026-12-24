// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitway_client/waitway_client.dart';

import '../theme/waitway_theme.dart';

/// Prominent pill displaying current estimated wait or honest unknown state.
class WaitEstimatePill extends StatelessWidget {
  final WaitEstimate estimate;
  final bool compact;

  const WaitEstimatePill({
    super.key,
    required this.estimate,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = WaitWayTheme.colorForEstimate(estimate);
    final label = switch (estimate.status) {
      EstimateStatus.available when estimate.estimatedMinutes != null =>
        estimate.estimatedMinutes == 0
            ? '< 1 min'
            : '~${estimate.estimatedMinutes} min',
      EstimateStatus.stale => 'Unknown · Stale',
      EstimateStatus.insufficientData =>
        estimate.crowdOnlyReportCount > 0
            ? 'Unknown · Crowd only'
            : 'No wait data',
      _ => 'Unknown',
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 12,
        vertical: compact ? 6 : 7,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: compact ? 12 : 13,
              fontWeight: FontWeight.w700,
              color: color,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

/// Crowd density badge showing English (and optional Hindi) queue level.
class CrowdBadge extends StatelessWidget {
  final CrowdLevel? level;
  final bool showHindi;

  const CrowdBadge({
    super.key,
    required this.level,
    this.showHindi = false,
  });

  @override
  Widget build(BuildContext context) {
    if (level == null) {
      return const _NeutralPill(
        icon: Icons.help_outline_rounded,
        label: 'No live crowd signal',
      );
    }

    final color = WaitWayTheme.colorForCrowd(level!);
    final icon = switch (level!) {
      CrowdLevel.noQueue => Icons.check_circle_outline_rounded,
      CrowdLevel.shortQueue => Icons.groups_2_rounded,
      CrowdLevel.longQueue => Icons.warning_amber_rounded,
    };
    final text = showHindi
        ? '${WaitWayTheme.englishCrowdLabel(level!)} · ${WaitWayTheme.hindiCrowdLabel(level!)}'
        : WaitWayTheme.englishCrowdLabel(level!);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Explicit badge distinguishing seeded demo locations from live user data.
class DemoDataBadge extends StatelessWidget {
  final bool isDemoPlace;
  final bool hasLiveUserReports;

  const DemoDataBadge({
    super.key,
    required this.isDemoPlace,
    required this.hasLiveUserReports,
  });

  @override
  Widget build(BuildContext context) {
    if (!isDemoPlace && !hasLiveUserReports) {
      return const SizedBox.shrink();
    }

    final label = hasLiveUserReports
        ? (isDemoPlace ? 'Demo + Live Reports' : 'Live Community')
        : 'Demo Sample';
    final color = hasLiveUserReports
        ? WaitWayTheme.roseSoft
        : WaitWayTheme.roseAccent;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.30)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _NeutralPill extends StatelessWidget {
  final IconData icon;
  final String label;

  const _NeutralPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: WaitWayTheme.slateMuted.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: WaitWayTheme.slateMuted.withValues(alpha: 0.28),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: WaitWayTheme.slateMuted),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: WaitWayTheme.slateMuted,
            ),
          ),
        ],
      ),
    );
  }
}
