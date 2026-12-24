// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitway_client/waitway_client.dart';

import '../theme/waitway_theme.dart';
import 'status_badges.dart';

/// Spacious rounded location card used across Home and Explore screens.
class PlaceCard extends StatefulWidget {
  final PlaceSummary summary;
  final VoidCallback onTap;

  const PlaceCard({
    super.key,
    required this.summary,
    required this.onTap,
  });

  @override
  State<PlaceCard> createState() => _PlaceCardState();
}

class _PlaceCardState extends State<PlaceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final place = widget.summary.place;
    final category = widget.summary.category;
    final estimate = widget.summary.estimate;
    final catColor = WaitWayTheme.accentForCategory(category.slug);

    final reportSummary = _reportCountSummary(estimate);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: _hovered
              ? WaitWayTheme.cardElevated
              : WaitWayTheme.cardSurface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: _hovered
                ? WaitWayTheme.rosePrimary.withValues(alpha: 0.6)
                : WaitWayTheme.glassBorder,
            width: 1.2,
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: WaitWayTheme.rosePrimary.withValues(alpha: 0.14),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ]
              : const [],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(22),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: catColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              WaitWayTheme.iconForCategory(category.iconKey),
                              size: 14,
                              color: catColor,
                            ),
                            const SizedBox(width: 6),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 160),
                              child: Text(
                                category.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: catColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      WaitEstimatePill(estimate: estimate, compact: true),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    place.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 18,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: WaitWayTheme.slateMuted,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${place.addressArea}, ${place.city}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            color: WaitWayTheme.slateMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      CrowdBadge(level: estimate.latestCrowdLevel),
                      DemoDataBadge(
                        isDemoPlace: place.isDemoData,
                        hasLiveUserReports: estimate.hasLiveUserReports,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(height: 1, color: WaitWayTheme.subtleBorder),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '$reportSummary · ${estimate.freshnessLabel}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: WaitWayTheme.softText,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        size: 16,
                        color: WaitWayTheme.rosePrimary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _reportCountSummary(WaitEstimate estimate) {
    if (estimate.recentReportCount == 0 && estimate.allTimeReportCount == 0) {
      return '0 reports';
    }
    if (estimate.status == EstimateStatus.stale) {
      return '${estimate.allTimeReportCount} older reports';
    }
    if (estimate.measuredReportCount > 0 && estimate.crowdOnlyReportCount > 0) {
      return '${estimate.measuredReportCount} timed + ${estimate.crowdOnlyReportCount} crowd';
    }
    if (estimate.measuredReportCount > 0) {
      return '${estimate.measuredReportCount} recent timed';
    }
    return '${estimate.crowdOnlyReportCount} crowd-only';
  }
}
