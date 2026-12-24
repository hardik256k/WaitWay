// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/waitway_theme.dart';

/// A brief reveal when a brand mark enters the screen.
class BrandReveal extends StatelessWidget {
  final Widget child;
  const BrandReveal({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.scale(scale: .88 + .12 * value, child: child),
      ),
    );
  }
}

/// A soft highlight that crosses a glass control on pointer entry.
class GlassShimmer extends StatefulWidget {
  final Widget child;
  const GlassShimmer({super.key, required this.child});

  @override
  State<GlassShimmer> createState() => _GlassShimmerState();
}

class _GlassShimmerState extends State<GlassShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 750),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MouseRegion(
    onEnter: (_) {
      if (!MediaQuery.disableAnimationsOf(context)) {
        _controller.forward(from: 0);
      }
    },
    child: Stack(
      children: [
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) => _controller.isAnimating
                    ? DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment(-3 + _controller.value * 6, -1),
                            end: Alignment(-1 + _controller.value * 6, 1),
                            colors: [
                              Colors.transparent,
                              WaitWayTheme.roseSoft.withValues(alpha: .25),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/// A short transition for changes between the main application views.
class PageReveal extends StatelessWidget {
  final Widget child;
  const PageReveal({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      child: child,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 8 * (1 - value)),
          child: child,
        ),
      ),
    );
  }
}
