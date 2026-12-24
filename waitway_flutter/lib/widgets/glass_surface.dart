import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

import '../theme/waitway_theme.dart';

/// Soft rose lighting and fine curves remain visible behind the glass.
class RoseBackdrop extends StatelessWidget {
  const RoseBackdrop({super.key});

  @override
  Widget build(BuildContext context) => const RepaintBoundary(
    child: CustomPaint(painter: _RoseBackdropPainter()),
  );
}

class _RoseBackdropPainter extends CustomPainter {
  const _RoseBackdropPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    canvas.drawRect(bounds, Paint()..color = WaitWayTheme.charcoalBackground);
    void glow(Offset center, double radius, Color color) {
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..shader = ui.Gradient.radial(
            center,
            radius,
            [color, color.withValues(alpha: 0)],
          ),
      );
    }

    glow(
      Offset(size.width * .82, size.height * .16),
      size.width * .55,
      WaitWayTheme.rosePrimary.withValues(alpha: .20),
    );
    glow(
      Offset(size.width * .08, size.height * .55),
      size.width * .48,
      WaitWayTheme.roseAccent.withValues(alpha: .10),
    );
    final line = Paint()
      ..color = WaitWayTheme.roseAccent.withValues(alpha: .12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (var i = 0; i < 7; i++) {
      final y = size.height * .19 + i * 14;
      final path = Path()
        ..moveTo(size.width * .39, y)
        ..cubicTo(
          size.width * .62,
          y - 120,
          size.width * .74,
          y + 100,
          size.width * 1.08,
          y - 55,
        );
      canvas.drawPath(path, line);
    }
  }

  @override
  bool shouldRepaint(covariant _RoseBackdropPainter oldDelegate) => false;
}

/// A clipped, translucent surface with a real background blur.
class GlassPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  const GlassPanel({super.key, required this.child, required this.padding});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(30);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: const Color(0x66000000),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: WaitWayTheme.rosePrimary.withValues(alpha: .06),
            blurRadius: 36,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  WaitWayTheme.roseAccent.withValues(alpha: .13),
                  const Color(0xAA343434),
                  const Color(0x99171717),
                ],
              ),
              border: Border.all(color: const Color(0x55FFF5F8)),
            ),
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}

/// A short entrance that respects the platform's reduced-motion setting.
class EntranceMotion extends StatefulWidget {
  final Widget child;
  const EntranceMotion({super.key, required this.child});

  @override
  State<EntranceMotion> createState() => _EntranceMotionState();
}

class _EntranceMotionState extends State<EntranceMotion>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 550),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (_controller.value == 0 && !_controller.isAnimating) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, .025),
          end: Offset.zero,
        ).animate(animation),
        child: widget.child,
      ),
    );
  }
}
