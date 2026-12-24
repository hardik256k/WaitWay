import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitway_client/waitway_client.dart';

import '../theme/waitway_theme.dart';

/// Interactive hourly historical wait chart and Best Time to Visit summary.
class HistoricalWaitChartSection extends StatefulWidget {
  final HistoricalSummary summary;

  const HistoricalWaitChartSection({
    super.key,
    required this.summary,
  });

  @override
  State<HistoricalWaitChartSection> createState() =>
      _HistoricalWaitChartSectionState();
}

class _HistoricalWaitChartSectionState
    extends State<HistoricalWaitChartSection> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final summary = widget.summary;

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
                Icons.schedule_rounded,
                color: WaitWayTheme.roseSoft,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Best Time to Visit & Historical Pattern',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            summary.summaryMessage,
            style: const TextStyle(
              fontSize: 13,
              color: WaitWayTheme.slateMuted,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 18),
          if (!summary.hasEnoughData)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: WaitWayTheme.charcoalSurface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: WaitWayTheme.subtleBorder),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.insights_outlined,
                    color: WaitWayTheme.slateMuted,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Insufficient historical observations',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: WaitWayTheme.iceWhite,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'We need at least ${summary.minimumRequiredObservations} timed reports across 3+ hours before recommending a quiet visit window. Currently recorded: ${summary.totalMeasuredObservations}.',
                          style: const TextStyle(
                            fontSize: 13,
                            color: WaitWayTheme.slateMuted,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          else ...[
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                if (summary.bestWindowLabel != null)
                  _WindowStatCard(
                    title: 'Quietest Historical Window',
                    value: summary.bestWindowLabel!,
                    subtitle: summary.bestWindowAverageMinutes != null
                        ? '~${summary.bestWindowAverageMinutes} min average wait'
                        : 'Lowest average wait',
                    color: WaitWayTheme.roseSoft,
                    icon: Icons.wb_twilight_rounded,
                  ),
                if (summary.peakWindowLabel != null)
                  _WindowStatCard(
                    title: 'Typical Peak Rush',
                    value: summary.peakWindowLabel!,
                    subtitle: summary.peakWindowAverageMinutes != null
                        ? '~${summary.peakWindowAverageMinutes} min average wait'
                        : 'Highest average wait',
                    color: WaitWayTheme.coralBusy,
                    icon: Icons.trending_up_rounded,
                  ),
              ],
            ),
            const SizedBox(height: 20),
            if (_selectedIndex != null &&
                _selectedIndex! >= 0 &&
                _selectedIndex! < summary.buckets.length)
              _SelectedBucketBanner(bucket: summary.buckets[_selectedIndex!])
            else
              const Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: Text(
                  'Tap any hour bar below to inspect average wait and sample count.',
                  style: TextStyle(
                    fontSize: 12,
                    color: WaitWayTheme.slateMuted,
                  ),
                ),
              ),
            SizedBox(
              height: 184,
              child: _HourlyBarWaveRow(
                buckets: summary.buckets,
                bestStartHour: summary.bestWindowStartHour,
                bestEndHour: summary.bestWindowEndHour,
                selectedIndex: _selectedIndex,
                onSelect: (index) => setState(() => _selectedIndex = index),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _WindowStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final Color color;
  final IconData icon;

  const _WindowStatCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 230),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: WaitWayTheme.slateMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: WaitWayTheme.softText,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SelectedBucketBanner extends StatelessWidget {
  final HistoricalBucket bucket;

  const _SelectedBucketBanner({required this.bucket});

  @override
  Widget build(BuildContext context) {
    final avgText = bucket.averageMinutes != null
        ? '~${bucket.averageMinutes!.round()} min avg'
        : 'No timed data';
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: WaitWayTheme.charcoalSurface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: WaitWayTheme.rosePrimary.withValues(alpha: 0.4),
        ),
      ),
      child: Text(
        '${bucket.label}: $avgText · ${bucket.observationCount} timed observations',
        style: const TextStyle(
          fontSize: 12.5,
          color: WaitWayTheme.roseSoft,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _HourlyBarWaveRow extends StatelessWidget {
  final List<HistoricalBucket> buckets;
  final int? bestStartHour;
  final int? bestEndHour;
  final int? selectedIndex;
  final ValueChanged<int> onSelect;

  const _HourlyBarWaveRow({
    required this.buckets,
    required this.bestStartHour,
    required this.bestEndHour,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final maxMinutes = buckets.fold<double>(
      10,
      (prev, b) => math.max(prev, b.averageMinutes ?? 0),
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (var i = 0; i < buckets.length; i++)
          Expanded(
            child: _BucketBar(
              bucket: buckets[i],
              maxMinutes: maxMinutes,
              isBestWindow: _isInBestWindow(buckets[i].hourOfDay),
              isSelected: selectedIndex == i,
              onTap: () => onSelect(i),
            ),
          ),
      ],
    );
  }

  bool _isInBestWindow(int hour) {
    if (bestStartHour == null || bestEndHour == null) return false;
    return hour >= bestStartHour! && hour < bestEndHour!;
  }
}

class _BucketBar extends StatelessWidget {
  final HistoricalBucket bucket;
  final double maxMinutes;
  final bool isBestWindow;
  final bool isSelected;
  final VoidCallback onTap;

  const _BucketBar({
    required this.bucket,
    required this.maxMinutes,
    required this.isBestWindow,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final avg = bucket.averageMinutes;
    final ratio = avg == null ? 0.04 : (avg / maxMinutes).clamp(0.08, 1.0);
    final barColor = avg == null
        ? WaitWayTheme.slateMuted.withValues(alpha: 0.22)
        : isBestWindow
        ? WaitWayTheme.roseSoft
        : (avg > 16 ? WaitWayTheme.coralBusy : WaitWayTheme.rosePrimary);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (avg != null)
              Text(
                '${avg.round()}m',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected
                      ? WaitWayTheme.iceWhite
                      : WaitWayTheme.slateMuted,
                ),
              ),
            const SizedBox(height: 4),
            Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: FractionallySizedBox(
                  heightFactor: ratio,
                  widthFactor: 0.72,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      gradient: avg == null
                          ? null
                          : LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                barColor,
                                barColor.withValues(alpha: 0.45),
                              ],
                            ),
                      color: avg == null ? barColor : null,
                      border: isSelected
                          ? Border.all(color: WaitWayTheme.iceWhite, width: 1.5)
                          : null,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              bucket.label,
              maxLines: 1,
              overflow: TextOverflow.visible,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: isBestWindow ? FontWeight.w700 : FontWeight.w500,
                color: isBestWindow
                    ? WaitWayTheme.roseSoft
                    : WaitWayTheme.slateMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
