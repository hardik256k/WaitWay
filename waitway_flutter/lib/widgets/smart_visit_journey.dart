// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitway_client/waitway_client.dart';

import '../theme/waitway_theme.dart';

/// A local visit plan. Sharing a report uses the same report form as the place page.
class SmartVisitJourney extends StatefulWidget {
  final HistoricalSummary history;
  final VoidCallback onSearch;
  final VoidCallback onReport;
  const SmartVisitJourney({
    super.key,
    required this.history,
    required this.onSearch,
    required this.onReport,
  });

  @override
  State<SmartVisitJourney> createState() => _SmartVisitJourneyState();
}

class _SmartVisitJourneyState extends State<SmartVisitJourney> {
  DateTime? _visit;
  bool _visited = false;
  static const _labels = [
    'Search',
    'Check wait',
    'Choose time',
    'Visit',
    'Share report',
  ];
  static const _icons = [
    Icons.search_rounded,
    Icons.schedule_rounded,
    Icons.event_rounded,
    Icons.place_outlined,
    Icons.rate_review_outlined,
  ];

  Future<void> _chooseTime() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _visit ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_visit ?? now),
    );
    if (time == null || !mounted) return;
    setState(() {
      _visit = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
      _visited = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final history = widget.history;
    final active = _visited
        ? 4
        : _visit != null
        ? 3
        : 1;
    final visit = _visit;
    final localizations = MaterialLocalizations.of(context);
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
          Text(
            'Best Time to Visit',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            history.hasEnoughData && history.bestWindowLabel != null
                ? '${history.bestWindowLabel} · ~${history.bestWindowAverageMinutes} min average'
                : 'Not enough timed observations to recommend a window yet.',
            style: const TextStyle(
              color: WaitWayTheme.roseSoft,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${history.totalMeasuredObservations} timed observations'
            '${history.includesDemoData ? ' · includes demo data' : ''}',
            style: const TextStyle(
              color: WaitWayTheme.slateMuted,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Smart Visit Journey',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (var i = 0; i < _labels.length; i++) ...[
                  if (i > 0)
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6),
                      child: Icon(
                        Icons.chevron_right_rounded,
                        color: WaitWayTheme.slateMuted,
                      ),
                    ),
                  AnimatedContainer(
                    duration: MediaQuery.disableAnimationsOf(context)
                        ? Duration.zero
                        : const Duration(milliseconds: 250),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: i == active
                          ? WaitWayTheme.rosePrimary.withValues(alpha: .18)
                          : WaitWayTheme.charcoalSurface,
                      border: Border.all(
                        color: i == active
                            ? WaitWayTheme.rosePrimary
                            : WaitWayTheme.glassBorder,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _icons[i],
                          size: 17,
                          color: i == active
                              ? WaitWayTheme.roseSoft
                              : WaitWayTheme.slateMuted,
                        ),
                        const SizedBox(width: 6),
                        Text(_labels[i]),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (visit != null)
            Text(
              'Planned for ${localizations.formatMediumDate(visit)} at ${localizations.formatTimeOfDay(TimeOfDay.fromDateTime(visit))}. Saved for this session only.',
              style: const TextStyle(color: WaitWayTheme.softText),
            ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              if (visit == null)
                ElevatedButton.icon(
                  onPressed: _chooseTime,
                  icon: const Icon(Icons.event_rounded),
                  label: const Text('Choose visit time'),
                )
              else ...[
                OutlinedButton(
                  onPressed: _chooseTime,
                  child: const Text('Change time'),
                ),
                if (!_visited)
                  ElevatedButton(
                    onPressed: () => setState(() => _visited = true),
                    child: const Text('Mark visited'),
                  )
                else
                  ElevatedButton(
                    onPressed: widget.onReport,
                    child: const Text('Share report'),
                  ),
              ],
              TextButton(
                onPressed: widget.onSearch,
                child: const Text('Search again'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
