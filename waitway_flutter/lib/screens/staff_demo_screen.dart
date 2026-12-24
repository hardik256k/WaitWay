// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:waitway_client/waitway_client.dart';

import '../services/waitway_api.dart';
import '../theme/waitway_theme.dart';
import '../widgets/status_badges.dart';

/// Demonstration Staff Update View for participating service counters.
class StaffDemoScreen extends StatefulWidget {
  final WaitWayApi api;
  final int? initialPlaceId;
  final ValueChanged<int> onOpenPlace;

  const StaffDemoScreen({
    super.key,
    required this.api,
    this.initialPlaceId,
    required this.onOpenPlace,
  });

  @override
  State<StaffDemoScreen> createState() => _StaffDemoScreenState();
}

class _StaffDemoScreenState extends State<StaffDemoScreen> {
  List<PlaceSummary> _places = const [];
  int? _selectedPlaceId;
  CrowdLevel _crowdLevel = CrowdLevel.shortQueue;
  int _waitMinutes = 8;
  final _minutesController = TextEditingController(text: '8');
  final _noteController = TextEditingController();
  bool _loading = true;
  bool _submitting = false;
  String? _error;
  WaitEstimate? _lastSubmittedEstimate;

  @override
  void initState() {
    super.initState();
    _loadPlaces();
  }

  @override
  void didUpdateWidget(covariant StaffDemoScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialPlaceId != null &&
        widget.initialPlaceId != oldWidget.initialPlaceId &&
        _places.any((p) => p.place.id == widget.initialPlaceId)) {
      setState(() {
        _selectedPlaceId = widget.initialPlaceId;
        _lastSubmittedEstimate = null;
      });
    }
  }

  @override
  void dispose() {
    _minutesController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _loadPlaces() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final places = await widget.api.listPlaces(sortBy: 'name');
      if (!mounted) return;
      final defaultId =
          widget.initialPlaceId != null &&
              places.any((p) => p.place.id == widget.initialPlaceId)
          ? widget.initialPlaceId
          : (places.isNotEmpty ? places.first.place.id : null);
      setState(() {
        _places = places;
        _selectedPlaceId = defaultId;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = '$error';
        _loading = false;
      });
    }
  }

  Future<void> _submit() async {
    final placeId = _selectedPlaceId;
    if (placeId == null) return;

    final parsed = int.tryParse(_minutesController.text.trim());
    if (parsed == null || parsed < 0 || parsed > 240) {
      setState(() {
        _error = 'Please enter an estimated wait between 0 and 240 minutes.';
      });
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });

    try {
      final updated = await widget.api.submitStaffUpdate(
        placeId: placeId,
        crowdLevel: _crowdLevel,
        estimatedWaitMinutes: parsed,
        note: _noteController.text.trim(),
      );
      final refreshedPlaces = await widget.api.listPlaces(sortBy: 'name');
      if (!mounted) return;
      setState(() {
        _places = refreshedPlaces;
        _lastSubmittedEstimate = updated;
        _submitting = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Staff Demo update persisted! Current estimate: ${WaitWayTheme.formatWaitHeadline(updated)}',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _error = 'Failed to submit staff update: $error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedSummary = _places
        .where((p) => p.place.id == _selectedPlaceId)
        .firstOrNull;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: WaitWayTheme.amberModerate.withValues(alpha: 0.11),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: WaitWayTheme.amberModerate.withValues(alpha: 0.4),
                    ),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.verified_user_outlined,
                        color: WaitWayTheme.amberModerate,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'DEMO STAFF WORKFLOW · PARTICIPATING COUNTER VIEW',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.6,
                                color: WaitWayTheme.amberModerate,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Real staff onboarding & verified counter auth are outside the hackathon MVP. Submissions here act as a live demonstration and persist directly to PostgreSQL.',
                              style: TextStyle(
                                fontSize: 13,
                                color: WaitWayTheme.softText,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  'Staff Counter Update',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 6),
                const Text(
                  'Publish an explicit counter wait estimate and crowd status for visitors planning their arrival.',
                  style: TextStyle(color: WaitWayTheme.slateMuted),
                ),
                const SizedBox(height: 22),
                if (_loading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(40),
                      child: CircularProgressIndicator(
                        color: WaitWayTheme.rosePrimary,
                      ),
                    ),
                  )
                else if (_places.isEmpty)
                  const Text('No locations available.')
                else
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: WaitWayTheme.cardSurface,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: WaitWayTheme.glassBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DropdownButtonFormField<int>(
                          initialValue: _selectedPlaceId,
                          isExpanded: true,
                          dropdownColor: WaitWayTheme.cardElevated,
                          decoration: const InputDecoration(
                            labelText: 'Participating Location',
                            prefixIcon: Icon(
                              Icons.storefront_rounded,
                              color: WaitWayTheme.rosePrimary,
                            ),
                          ),
                          items: _places.map((s) {
                            return DropdownMenuItem<int>(
                              value: s.place.id,
                              child: Text(
                                '${s.place.name} (${s.category.name})',
                                overflow: TextOverflow.ellipsis,
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedPlaceId = value;
                              _lastSubmittedEstimate = null;
                            });
                          },
                        ),
                        if (selectedSummary != null) ...[
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: WaitWayTheme.charcoalSurface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: WaitWayTheme.subtleBorder,
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Current Public Estimate',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: WaitWayTheme.slateMuted,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        selectedSummary
                                            .estimate
                                            .confidenceLabel,
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          color: WaitWayTheme.softText,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                WaitEstimatePill(
                                  estimate: selectedSummary.estimate,
                                ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 22),
                        const Text(
                          'Counter Crowd Status',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: WaitWayTheme.iceWhite,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: CrowdLevel.values.map((level) {
                            final selected = _crowdLevel == level;
                            final color = WaitWayTheme.colorForCrowd(level);
                            return ChoiceChip(
                              label: Text(
                                '${WaitWayTheme.englishCrowdLabel(level)} · ${WaitWayTheme.hindiCrowdLabel(level)}',
                              ),
                              selected: selected,
                              selectedColor: color.withValues(alpha: 0.22),
                              backgroundColor: WaitWayTheme.charcoalSurface,
                              side: BorderSide(
                                color: selected
                                    ? color
                                    : WaitWayTheme.glassBorder,
                              ),
                              labelStyle: TextStyle(
                                color: selected ? color : WaitWayTheme.softText,
                                fontWeight: FontWeight.w600,
                              ),
                              onSelected: (_) =>
                                  setState(() => _crowdLevel = level),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 22),
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Estimated Wait Time (minutes)',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: WaitWayTheme.iceWhite,
                                ),
                              ),
                            ),
                            Text(
                              '$_waitMinutes min',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: WaitWayTheme.roseSoft,
                              ),
                            ),
                          ],
                        ),
                        Slider(
                          value: _waitMinutes.toDouble().clamp(0, 60),
                          min: 0,
                          max: 60,
                          divisions: 60,
                          activeColor: WaitWayTheme.rosePrimary,
                          inactiveColor: WaitWayTheme.charcoalSurface,
                          onChanged: (v) {
                            final rounded = v.round();
                            setState(() {
                              _waitMinutes = rounded;
                              _minutesController.text = '$rounded';
                            });
                          },
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _minutesController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          decoration: const InputDecoration(
                            labelText: 'Exact wait minutes (0–240)',
                          ),
                          onChanged: (text) {
                            final parsed = int.tryParse(text);
                            if (parsed != null && parsed <= 60) {
                              setState(() => _waitMinutes = parsed);
                            }
                          },
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          controller: _noteController,
                          maxLength: 140,
                          decoration: const InputDecoration(
                            labelText:
                                'Counter note (e.g. "Express desk 3 opened")',
                            counterText: '',
                          ),
                        ),
                        if (_error != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            _error!,
                            style: const TextStyle(
                              color: WaitWayTheme.coralBusy,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                        const SizedBox(height: 20),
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
                                : const Icon(Icons.publish_rounded),
                            label: Text(
                              _submitting
                                  ? 'Publishing update...'
                                  : 'Publish Staff Demo Update',
                            ),
                          ),
                        ),
                        if (_lastSubmittedEstimate != null &&
                            _selectedPlaceId != null) ...[
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: WaitWayTheme.roseSoft.withValues(
                                alpha: 0.1,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: WaitWayTheme.roseSoft.withValues(
                                  alpha: 0.4,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.check_circle_rounded,
                                  color: WaitWayTheme.roseSoft,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    'Updated! Public wait is now ${WaitWayTheme.formatWaitHeadline(_lastSubmittedEstimate!)}.',
                                    style: const TextStyle(
                                      color: WaitWayTheme.iceWhite,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      widget.onOpenPlace(_selectedPlaceId!),
                                  child: const Text('View place'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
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
