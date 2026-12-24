// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitway_client/waitway_client.dart';

import '../services/waitway_api.dart';
import '../theme/waitway_theme.dart';

/// Answers are assembled from the current WaitWay dataset.
class WaitWayAssistant extends StatefulWidget {
  final WaitWayApi api;
  final ValueChanged<int> onOpenPlace;
  const WaitWayAssistant({
    super.key,
    required this.api,
    required this.onOpenPlace,
  });

  @override
  State<WaitWayAssistant> createState() => _WaitWayAssistantState();
}

class _Answer {
  final String question;
  final String text;
  final List<PlaceSummary> places;
  const _Answer(this.question, this.text, [this.places = const []]);
}

class _WaitWayAssistantState extends State<WaitWayAssistant> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final _answers = <_Answer>[];
  bool _busy = false;
  static const _suggestions = [
    'Which clinic has the shortest wait?',
    'When is the canteen quieter?',
    'Find a public office with a short wait',
  ];
  static const _keywords = <String, List<String>>{
    'food_canteens': [
      'canteen',
      'cafe',
      'cafeteria',
      'food',
      'mess',
      'campus',
      'student',
    ],
    'healthcare_labs': [
      'clinic',
      'hospital',
      'health',
      'lab',
      'diagnostic',
      'opd',
    ],
    'banking_counters': ['bank', 'banking', 'teller'],
    'government_services': [
      'public office',
      'government',
      'municipal',
      'citizen',
      'seva',
    ],
    'transport_counters': [
      'metro',
      'transport',
      'ticket',
      'station',
      'terminal',
    ],
    'retail_checkout': ['retail', 'shop', 'market', 'checkout', 'grocery'],
  };

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _scrollDown() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (mounted && _scroll.hasClients) {
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    }
  });

  Future<void> _ask(String question) async {
    final q = question.trim();
    if (q.isEmpty || _busy) return;
    _input.clear();
    setState(() => _busy = true);
    final lower = q.toLowerCase();
    final history =
        lower.contains('when') ||
        lower.contains('time to') ||
        lower.contains('quieter') ||
        lower.contains('best time');
    try {
      final all = await widget.api.listPlaces();
      final matching = _keywords.entries
          .where(
            (entry) => entry.value.any(
              (word) => RegExp(
                r'(^|[^a-z])' + RegExp.escape(word) + r'([^a-z]|$)',
              ).hasMatch(lower),
            ),
          )
          .map((e) => e.key)
          .toSet();
      final named = all
          .where((p) => lower.contains(p.place.name.toLowerCase()))
          .toList();
      final candidates = named.isNotEmpty
          ? named
          : all.where((p) => matching.contains(p.category.slug)).toList();
      final usable =
          candidates
              .where(
                (p) =>
                    p.estimate.status == EstimateStatus.available &&
                    p.estimate.estimatedMinutes != null,
              )
              .toList()
            ..sort(
              (a, b) => a.estimate.estimatedMinutes!.compareTo(
                b.estimate.estimatedMinutes!,
              ),
            );
      _Answer answer;
      if (candidates.isEmpty) {
        answer = _Answer(
          q,
          'Try asking about food, clinics, banks, public offices, transport or retail. You can also name a listed place.',
        );
      } else if (history) {
        final chosen = (usable.isNotEmpty ? usable : candidates).first;
        final detail = await widget.api.getPlaceDetails(chosen.place.id!);
        final h = detail?.historicalSummary;
        final text = h != null && h.hasEnoughData && h.bestWindowLabel != null
            ? '${chosen.place.name} has a quieter observed window of ${h.bestWindowLabel}, averaging ~${h.bestWindowAverageMinutes} min across the historical profile.${h.includesDemoData ? ' Includes demo observations.' : ''}'
            : 'There are too few timed observations to recommend a visit window for ${chosen.place.name}.';
        answer = _Answer(q, text, [chosen]);
      } else if (usable.isEmpty) {
        answer = _Answer(
          q,
          'Matching places have no recent timed estimates. Open a place to check its report activity.',
          candidates.take(3).toList(),
        );
      } else {
        answer = _Answer(
          q,
          'These matching places have the shortest recent reported estimates. Times can change and may include demo observations.',
          usable.take(3).toList(),
        );
      }
      if (!mounted) return;
      setState(() {
        _answers.add(answer);
        _busy = false;
      });
      _scrollDown();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _answers.add(
          _Answer(q, 'I could not load the latest reports. Please try again.'),
        );
        _busy = false;
      });
      _scrollDown();
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    return SafeArea(
      child: SizedBox(
        height: height * .78,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            18,
            20,
            16 + MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.auto_awesome_rounded,
                    color: WaitWayTheme.rosePrimary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'WaitWay Assistant',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Guided answers from WaitWay reports',
                  style: TextStyle(
                    color: WaitWayTheme.slateMuted,
                    fontSize: 12,
                  ),
                ),
              ),
              const Divider(height: 22),
              Expanded(
                child: ListView(
                  controller: _scroll,
                  children: [
                    if (_answers.isEmpty) ...[
                      const Text('What would you like to know?'),
                      const SizedBox(height: 10),
                      for (final suggestion in _suggestions)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: OutlinedButton(
                            onPressed: () => _ask(suggestion),
                            child: Text(suggestion),
                          ),
                        ),
                    ],
                    for (final answer in _answers)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              answer.question,
                              style: const TextStyle(
                                color: WaitWayTheme.roseSoft,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(answer.text),
                            for (final place in answer.places)
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(place.place.name),
                                subtitle: Text(
                                  place.estimate.estimatedMinutes != null &&
                                          place.estimate.status ==
                                              EstimateStatus.available
                                      ? '~${place.estimate.estimatedMinutes} min estimated'
                                      : 'Wait unknown',
                                ),
                                trailing: const Icon(
                                  Icons.arrow_forward_rounded,
                                ),
                                onTap: () {
                                  Navigator.pop(context);
                                  widget.onOpenPlace(place.place.id!);
                                },
                              ),
                          ],
                        ),
                      ),
                    if (_busy) const LinearProgressIndicator(),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      onSubmitted: _ask,
                      decoration: const InputDecoration(
                        hintText: 'Ask about a place or sector',
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Send',
                    onPressed: _busy ? null : () => _ask(_input.text),
                    icon: const Icon(
                      Icons.send_rounded,
                      color: WaitWayTheme.rosePrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
