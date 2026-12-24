import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitway_client/waitway_client.dart';

import '../services/waitway_api.dart';
import '../theme/waitway_theme.dart';

/// Opens the live Queue Timer modal (Start -> Finish -> Confirm -> Submit).
Future<WaitEstimate?> showQueueTimerModal({
  required BuildContext context,
  required WaitWayApi api,
  required Place place,
}) {
  return showModalBottomSheet<WaitEstimate>(
    context: context,
    isScrollControlled: true,
    isDismissible: false,
    backgroundColor: Colors.transparent,
    builder: (ctx) => _QueueTimerSheet(api: api, place: place),
  );
}

enum _TimerStage { ready, running, confirm }

class _QueueTimerSheet extends StatefulWidget {
  final WaitWayApi api;
  final Place place;

  const _QueueTimerSheet({required this.api, required this.place});

  @override
  State<_QueueTimerSheet> createState() => _QueueTimerSheetState();
}

class _QueueTimerSheetState extends State<_QueueTimerSheet> {
  _TimerStage _stage = _TimerStage.ready;
  DateTime? _startedAt;
  Timer? _ticker;
  int _elapsedSeconds = 0;
  CrowdLevel _confirmCrowd = CrowdLevel.shortQueue;
  final _noteController = TextEditingController();
  bool _submitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _ticker?.cancel();
    _noteController.dispose();
    super.dispose();
  }

  void _startWaiting() {
    _startedAt = DateTime.now();
    _elapsedSeconds = 0;
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _startedAt == null) return;
      setState(() {
        _elapsedSeconds = DateTime.now().difference(_startedAt!).inSeconds;
      });
    });
    setState(() {
      _stage = _TimerStage.running;
      _errorMessage = null;
    });
  }

  void _finishWaiting() {
    _ticker?.cancel();
    if (_startedAt != null) {
      _elapsedSeconds = DateTime.now().difference(_startedAt!).inSeconds;
    }
    final approxMinutes = (_elapsedSeconds / 60.0).round();
    setState(() {
      _stage = _TimerStage.confirm;
      _confirmCrowd = approxMinutes <= 3
          ? CrowdLevel.noQueue
          : (approxMinutes <= 12
                ? CrowdLevel.shortQueue
                : CrowdLevel.longQueue);
    });
  }

  void _resetTimer() {
    _ticker?.cancel();
    _startedAt = null;
    setState(() {
      _elapsedSeconds = 0;
      _stage = _TimerStage.ready;
      _errorMessage = null;
    });
  }

  Future<void> _confirmAndSubmit() async {
    setState(() {
      _submitting = true;
      _errorMessage = null;
    });
    try {
      final estimate = await widget.api.submitTimedReport(
        placeId: widget.place.id!,
        elapsedSeconds: _elapsedSeconds,
        crowdLevel: _confirmCrowd,
        note: _noteController.text.trim(),
      );
      if (!mounted) return;
      Navigator.of(context).pop(estimate);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _errorMessage = 'Failed to save timed report: $error';
      });
    }
  }

  String _formatClock(int totalSeconds) {
    final mins = totalSeconds ~/ 60;
    final secs = totalSeconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final roundedMinutes = (_elapsedSeconds / 60.0).round();

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Container(
          margin: EdgeInsets.fromLTRB(12, 24, 12, 12 + bottomInset),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: WaitWayTheme.cardSurface,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: WaitWayTheme.roseAccent.withValues(alpha: 0.45),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.45),
                blurRadius: 32,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: WaitWayTheme.roseAccent.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.timer_rounded,
                        color: WaitWayTheme.roseAccent,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Live Queue Timer',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(
                            widget.place.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              color: WaitWayTheme.slateMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close timer',
                      onPressed: _submitting
                          ? null
                          : () {
                              _ticker?.cancel();
                              Navigator.of(context).pop();
                            },
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  width: 184,
                  height: 184,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: WaitWayTheme.charcoalSurface,
                    border: Border.all(
                      color: _stage == _TimerStage.running
                          ? WaitWayTheme.rosePrimary
                          : WaitWayTheme.glassBorder,
                      width: _stage == _TimerStage.running ? 4 : 2,
                    ),
                    boxShadow: _stage == _TimerStage.running
                        ? [
                            BoxShadow(
                              color: WaitWayTheme.rosePrimary.withValues(
                                alpha: 0.25,
                              ),
                              blurRadius: 28,
                              spreadRadius: 2,
                            ),
                          ]
                        : const [],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _formatClock(_elapsedSeconds),
                        style: Theme.of(context).textTheme.displayMedium
                            ?.copyWith(
                              fontSize: 40,
                              color: _stage == _TimerStage.running
                                  ? WaitWayTheme.roseSoft
                                  : WaitWayTheme.iceWhite,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        switch (_stage) {
                          _TimerStage.ready => 'Ready to measure',
                          _TimerStage.running => 'Timing your wait...',
                          _TimerStage.confirm =>
                            '~$roundedMinutes min measured',
                        },
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: WaitWayTheme.slateMuted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                if (_stage == _TimerStage.ready) ...[
                  const Text(
                    'Tap "Start waiting" when you join the queue, and "Finish waiting" when you reach the counter.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.5,
                      color: WaitWayTheme.softText,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _startWaiting,
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Start waiting'),
                    ),
                  ),
                ] else if (_stage == _TimerStage.running) ...[
                  const Text(
                    'Stopwatch is running. Tap below as soon as your turn arrives.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.5,
                      color: WaitWayTheme.softText,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _resetTimer,
                          child: const Text('Reset'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton.icon(
                          onPressed: _finishWaiting,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: WaitWayTheme.roseSoft,
                          ),
                          icon: const Icon(Icons.stop_rounded),
                          label: const Text('Finish waiting'),
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: WaitWayTheme.charcoalSurface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: WaitWayTheme.roseSoft.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Text(
                      'Confirm your measured wait: ${_formatClock(_elapsedSeconds)} ($roundedMinutes min rounded). Select how busy the queue looked:',
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: WaitWayTheme.iceWhite,
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: CrowdLevel.values.map((level) {
                      final selected = _confirmCrowd == level;
                      final color = WaitWayTheme.colorForCrowd(level);
                      return ChoiceChip(
                        label: Text(WaitWayTheme.englishCrowdLabel(level)),
                        selected: selected,
                        selectedColor: color.withValues(alpha: 0.22),
                        backgroundColor: WaitWayTheme.charcoalSurface,
                        side: BorderSide(
                          color: selected ? color : WaitWayTheme.glassBorder,
                        ),
                        labelStyle: TextStyle(
                          color: selected ? color : WaitWayTheme.softText,
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: (_) =>
                            setState(() => _confirmCrowd = level),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _noteController,
                    maxLength: 120,
                    decoration: const InputDecoration(
                      labelText: 'Optional note about counter speed',
                      counterText: '',
                    ),
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      _errorMessage!,
                      style: const TextStyle(
                        color: WaitWayTheme.coralBusy,
                        fontSize: 13,
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _submitting ? null : _resetTimer,
                          child: const Text('Discard'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton.icon(
                          onPressed: _submitting ? null : _confirmAndSubmit,
                          icon: _submitting
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: WaitWayTheme.charcoalBackground,
                                  ),
                                )
                              : const Icon(Icons.check_rounded),
                          label: Text(
                            _submitting ? 'Submitting...' : 'Confirm & Submit',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
