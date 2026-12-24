// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitway_client/waitway_client.dart';

import '../theme/waitway_theme.dart';

/// Animates changes in the reported estimate while preserving unknown states.
class LiveWaitCounter extends StatelessWidget {
  final WaitEstimate estimate;
  final TextStyle? style;
  const LiveWaitCounter({super.key, required this.estimate, this.style});

  @override
  Widget build(BuildContext context) {
    final minutes = estimate.status == EstimateStatus.available
        ? estimate.estimatedMinutes
        : null;
    if (minutes == null) {
      return Text(WaitWayTheme.formatWaitHeadline(estimate), style: style);
    }
    return Semantics(
      label: 'Estimated wait $minutes minutes',
      excludeSemantics: true,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: minutes.toDouble(), end: minutes.toDouble()),
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 650),
        curve: Curves.easeOutCubic,
        builder: (context, value, _) =>
            Text('~${value.round()} min', style: style),
      ),
    );
  }
}
