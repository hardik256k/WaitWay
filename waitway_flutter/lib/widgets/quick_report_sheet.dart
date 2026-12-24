// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:waitway_client/waitway_client.dart';

import '../services/waitway_api.dart';
import '../theme/waitway_theme.dart';

/// Opens the accessible bilingual Quick Report bottom sheet / dialog.
Future<WaitEstimate?> showQuickReportModal({
  required BuildContext context,
  required WaitWayApi api,
  required Place place,
}) {
  return showModalBottomSheet<WaitEstimate>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => _QuickReportSheet(api: api, place: place),
  );
}

class _QuickReportSheet extends StatefulWidget {
  final WaitWayApi api;
  final Place place;

  const _QuickReportSheet({required this.api, required this.place});

  @override
  State<_QuickReportSheet> createState() => _QuickReportSheetState();
}

class _QuickReportSheetState extends State<_QuickReportSheet> {
  CrowdLevel? _selectedCrowd;
  final _minutesController = TextEditingController();
  final _noteController = TextEditingController();
  bool _submitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _minutesController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_selectedCrowd == null) {
      setState(() {
        _errorMessage = 'Please tap a crowd level above / कृपया भीड़ चुनें';
      });
      return;
    }

    int? observedMinutes;
    final rawMinutes = _minutesController.text.trim();
    if (rawMinutes.isNotEmpty) {
      final parsed = int.tryParse(rawMinutes);
      if (parsed == null || parsed < 0 || parsed > 240) {
        setState(() {
          _errorMessage = 'Observed minutes must be between 0 and 240.';
        });
        return;
      }
      observedMinutes = parsed;
    }

    setState(() {
      _submitting = true;
      _errorMessage = null;
    });

    try {
      final estimate = await widget.api.submitQuickReport(
        placeId: widget.place.id!,
        crowdLevel: _selectedCrowd!,
        observedMinutes: observedMinutes,
        note: _noteController.text.trim(),
      );
      if (!mounted) return;
      Navigator.of(context).pop(estimate);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _errorMessage = 'Could not save report: $error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 580),
        child: Container(
          margin: EdgeInsets.fromLTRB(12, 24, 12, 12 + bottomInset),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: WaitWayTheme.cardSurface,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: WaitWayTheme.rosePrimary.withValues(alpha: 0.45),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: WaitWayTheme.rosePrimary.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.touch_app_rounded,
                        color: WaitWayTheme.rosePrimary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Quick Crowd Report · तुरंत अपडेट',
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
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const Text(
                  '1. Tap how busy it looks right now · अभी कितनी भीड़ है?',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: WaitWayTheme.softText,
                  ),
                ),
                const SizedBox(height: 12),
                _CrowdOptionTile(
                  level: CrowdLevel.noQueue,
                  icon: Icons.check_circle_rounded,
                  selected: _selectedCrowd == CrowdLevel.noQueue,
                  onTap: () => setState(() {
                    _selectedCrowd = CrowdLevel.noQueue;
                    _errorMessage = null;
                  }),
                ),
                const SizedBox(height: 10),
                _CrowdOptionTile(
                  level: CrowdLevel.shortQueue,
                  icon: Icons.groups_rounded,
                  selected: _selectedCrowd == CrowdLevel.shortQueue,
                  onTap: () => setState(() {
                    _selectedCrowd = CrowdLevel.shortQueue;
                    _errorMessage = null;
                  }),
                ),
                const SizedBox(height: 10),
                _CrowdOptionTile(
                  level: CrowdLevel.longQueue,
                  icon: Icons.hourglass_top_rounded,
                  selected: _selectedCrowd == CrowdLevel.longQueue,
                  onTap: () => setState(() {
                    _selectedCrowd = CrowdLevel.longQueue;
                    _errorMessage = null;
                  }),
                ),
                const SizedBox(height: 18),
                const Text(
                  '2. Optional: Observed wait in minutes · वैकल्पिक: कितने मिनट लगे?',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: WaitWayTheme.softText,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [2, 5, 10, 20, 30].map((mins) {
                    return ActionChip(
                      label: Text('$mins min'),
                      backgroundColor: WaitWayTheme.charcoalSurface,
                      side: const BorderSide(color: WaitWayTheme.glassBorder),
                      labelStyle: const TextStyle(
                        color: WaitWayTheme.roseSoft,
                        fontWeight: FontWeight.w600,
                      ),
                      onPressed: () {
                        _minutesController.text = '$mins';
                        setState(() {});
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _minutesController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          labelText: 'Observed wait (minutes, optional)',
                          hintText: 'Leave blank if you only saw crowd size',
                          suffixIcon: _minutesController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear_rounded),
                                  onPressed: () {
                                    _minutesController.clear();
                                    setState(() {});
                                  },
                                )
                              : null,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Honesty rule: Leaving minutes blank updates the crowd badge only. Crowd level alone is never converted into wait minutes.',
                  style: TextStyle(
                    fontSize: 12,
                    color: WaitWayTheme.slateMuted,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _noteController,
                  maxLength: 120,
                  decoration: const InputDecoration(
                    labelText: 'Optional note (e.g. "2 counters open")',
                    counterText: '',
                  ),
                ),
                if (_errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: WaitWayTheme.coralBusy.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: WaitWayTheme.coralBusy.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(
                        color: WaitWayTheme.coralBusy,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _submitting ? null : _submit,
                    icon: _submitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: WaitWayTheme.charcoalBackground,
                            ),
                          )
                        : const Icon(Icons.send_rounded),
                    label: Text(
                      _submitting
                          ? 'Saving to WaitWay...'
                          : 'Submit Report · रिपोर्ट भेजें',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CrowdOptionTile extends StatelessWidget {
  final CrowdLevel level;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _CrowdOptionTile({
    required this.level,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = WaitWayTheme.colorForCrowd(level);
    final en = WaitWayTheme.englishCrowdLabel(level);
    final hi = WaitWayTheme.hindiCrowdLabel(level);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: selected
                ? color.withValues(alpha: 0.18)
                : WaitWayTheme.charcoalSurface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? color : WaitWayTheme.glassBorder,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: color, size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      en,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: selected ? color : WaitWayTheme.iceWhite,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hi,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: WaitWayTheme.softText,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: selected ? color : WaitWayTheme.slateMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
