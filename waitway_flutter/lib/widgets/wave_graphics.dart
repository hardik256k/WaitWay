import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/waitway_theme.dart';

/// WaitWay's rose W, route and clock-pin emblem.
class WaitWayLogoMark extends StatelessWidget {
  final double size;
  const WaitWayLogoMark({super.key, this.size = 36});

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'WaitWay logo',
    image: true,
    child: Image.asset(
      'assets/waitway-logo.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      excludeFromSemantics: true,
      filterQuality: FilterQuality.medium,
    ),
  );
}

/// Two-tone wordmark paired with the supplied emblem.
class WaitWayWordmark extends StatelessWidget {
  final TextStyle? style;
  const WaitWayWordmark({super.key, this.style});

  @override
  Widget build(BuildContext context) => Text.rich(
    TextSpan(
      text: 'Wait',
      children: const [
        TextSpan(
          text: 'Way',
          style: TextStyle(color: WaitWayTheme.rosePrimary),
        ),
      ],
    ),
    style: style,
  );
}

/// Animated multi-layer wave illustration for the WaitWay homepage hero.
class HeroWaveArtwork extends StatefulWidget {
  final int totalPlaces;
  final int quieterCount;
  final String? fastestPlaceName;
  final int? fastestMinutes;

  const HeroWaveArtwork({
    super.key,
    required this.totalPlaces,
    required this.quieterCount,
    this.fastestPlaceName,
    this.fastestMinutes,
  });

  @override
  State<HeroWaveArtwork> createState() => _HeroWaveArtworkState();
}

class _HeroWaveArtworkState extends State<HeroWaveArtwork>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).width < 1100 ? 390 : 340,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xAA343434),
            Color(0x88171717),
          ],
        ),
        border: Border.all(
          color: WaitWayTheme.roseAccent.withValues(alpha: 0.25),
        ),
        boxShadow: [
          BoxShadow(
            color: WaitWayTheme.rosePrimary.withValues(alpha: 0.14),
            blurRadius: 36,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return CustomPaint(
                  painter: _HeroWavePainter(
                    phase: _controller.value * math.pi * 2,
                  ),
                );
              },
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: WaitWayTheme.rosePrimary.withValues(
                            alpha: 0.14,
                          ),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: WaitWayTheme.rosePrimary.withValues(
                              alpha: 0.4,
                            ),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.waves_rounded,
                              size: 14,
                              color: WaitWayTheme.roseSoft,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'QUEUE FLOW PULSE',
                              style: TextStyle(
                                fontSize: 11,
                                letterSpacing: 0.9,
                                fontWeight: FontWeight.w700,
                                color: WaitWayTheme.roseSoft,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '6 Sectors',
                        style: TextStyle(
                          fontSize: 12,
                          color: WaitWayTheme.softText.withValues(alpha: 0.85),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 90),
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) => Transform.translate(
                      offset: Offset(
                        0,
                        3 * math.sin(_controller.value * math.pi * 2),
                      ),
                      child: child,
                    ),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _MiniHeroGlassChip(
                          label: 'Quieter now',
                          value: widget.quieterCount > 0
                              ? '${widget.quieterCount} spots <= 8 min'
                              : 'Awaiting reports',
                          accent: WaitWayTheme.roseSoft,
                        ),
                        if (widget.fastestPlaceName != null &&
                            widget.fastestMinutes != null)
                          _MiniHeroGlassChip(
                            label: 'Fastest counter',
                            value:
                                '${widget.fastestPlaceName!} (~${widget.fastestMinutes}m)',
                            accent: WaitWayTheme.roseAccent,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniHeroGlassChip extends StatelessWidget {
  final String label;
  final String value;
  final Color accent;

  const _MiniHeroGlassChip({
    required this.label,
    required this.value,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: WaitWayTheme.charcoalBackground.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.withValues(alpha: 0.32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: WaitWayTheme.slateMuted,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              color: accent,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroWavePainter extends CustomPainter {
  final double phase;

  const _HeroWavePainter({required this.phase});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Subtle radial glow behind waves.
    final glowPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0.2, -0.1),
        radius: 0.85,
        colors: [
          WaitWayTheme.rosePrimary.withValues(alpha: 0.20),
          WaitWayTheme.roseAccent.withValues(alpha: 0.06),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), glowPaint);

    // Subtle horizontal grid lines.
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.045)
      ..strokeWidth = 1;
    for (var i = 1; i <= 4; i++) {
      final y = h * (i / 5);
      canvas.drawLine(Offset(0, y), Offset(w, y), gridPaint);
    }

    // Back wave fill (rush-hour peak curving down).
    _drawFilledWave(
      canvas: canvas,
      size: size,
      baseY: h * 0.56,
      amplitude: h * 0.14,
      frequency: 1.6,
      phaseShift: phase,
      topColor: WaitWayTheme.roseAccent.withValues(alpha: 0.16),
      bottomColor: WaitWayTheme.roseAccent.withValues(alpha: 0.0),
      strokeColor: WaitWayTheme.roseAccent.withValues(alpha: 0.35),
      strokeWidth: 1.5,
    );

    // Primary smooth electric teal wave.
    _drawFilledWave(
      canvas: canvas,
      size: size,
      baseY: h * 0.50,
      amplitude: h * 0.11,
      frequency: 2.1,
      phaseShift: -phase,
      topColor: WaitWayTheme.rosePrimary.withValues(alpha: 0.25),
      bottomColor: WaitWayTheme.rosePrimary.withValues(alpha: 0.01),
      strokeColor: WaitWayTheme.rosePrimary,
      strokeWidth: 2.6,
    );

    // Foreground soft mint wave.
    _drawFilledWave(
      canvas: canvas,
      size: size,
      baseY: h * 0.63,
      amplitude: h * 0.075,
      frequency: 2.6,
      phaseShift: phase + 1.4,
      topColor: WaitWayTheme.roseSoft.withValues(alpha: 0.14),
      bottomColor: Colors.transparent,
      strokeColor: WaitWayTheme.roseSoft.withValues(alpha: 0.85),
      strokeWidth: 2.0,
    );

    // A small route and its stops sit behind the flowing queue signal.
    final route = Path()
      ..moveTo(w * .08, h * .38)
      ..lineTo(w * .28, h * .30)
      ..lineTo(w * .49, h * .34)
      ..lineTo(w * .72, h * .23)
      ..lineTo(w * .93, h * .29);
    canvas.drawPath(
      route,
      Paint()
        ..color = WaitWayTheme.roseSoft.withValues(alpha: .22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    for (final point in [
      const Offset(.28, .30),
      const Offset(.49, .34),
      const Offset(.72, .23),
    ]) {
      canvas.drawCircle(
        Offset(point.dx * w, point.dy * h),
        3,
        Paint()..color = WaitWayTheme.roseAccent.withValues(alpha: .65),
      );
    }

    // A translucent orb and a little spider travel with the pulse.
    final orb = Offset(w * (.83 + .025 * math.sin(phase)), h * .12);
    final orbRect = Rect.fromCircle(center: orb, radius: 21);
    canvas.drawCircle(
      orb,
      21,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-.45, -.5),
          colors: [Color(0x99F4C2D7), Color(0x33E8A0BF), Color(0x00E8A0BF)],
        ).createShader(orbRect),
    );
    final t = .5 + .34 * math.sin(phase);
    final x = w * t;
    final y =
        h * .50 +
        math.sin(t * math.pi * 2 * 2.1 - phase) * h * .11 * (1 - t * .25);
    final spider = Offset(x, y - 13);
    final thread = Paint()
      ..color = WaitWayTheme.roseSoft.withValues(alpha: .45)
      ..strokeWidth = 1;
    canvas.drawLine(Offset(x, h * .16), spider, thread);
    canvas.save();
    canvas.translate(spider.dx, spider.dy);
    final legs = Paint()
      ..color = WaitWayTheme.roseSoft
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    for (final side in [-1.0, 1.0]) {
      for (var i = 0; i < 4; i++) {
        final dy = -5.0 + i * 3.5;
        final flex = math.sin(phase * 3 + i) * 1.3;
        final leg = Path()
          ..moveTo(side * 3, dy)
          ..lineTo(side * (9 + i % 2 * 2), dy - 4 + flex)
          ..lineTo(side * (12 + i % 2 * 2), dy + 3 + flex);
        canvas.drawPath(leg, legs);
      }
    }
    canvas.drawOval(
      const Rect.fromLTWH(-4.5, -6, 9, 11),
      Paint()..color = WaitWayTheme.rosePrimary,
    );
    canvas.drawCircle(
      const Offset(0, 4),
      3,
      Paint()..color = WaitWayTheme.roseSoft,
    );
    canvas.restore();

    // Two glowing flow nodes riding the primary wave.
    for (final t in [0.28, 0.72]) {
      final x = w * t;
      final y =
          h * 0.50 +
          math.sin(t * math.pi * 2 * 2.1 - phase) * (h * 0.11) * (1 - t * 0.25);
      canvas.drawCircle(
        Offset(x, y),
        9,
        Paint()..color = WaitWayTheme.roseSoft.withValues(alpha: 0.22),
      );
      canvas.drawCircle(
        Offset(x, y),
        4.2,
        Paint()..color = WaitWayTheme.roseSoft,
      );
    }
  }

  void _drawFilledWave({
    required Canvas canvas,
    required Size size,
    required double baseY,
    required double amplitude,
    required double frequency,
    required double phaseShift,
    required Color topColor,
    required Color bottomColor,
    required Color strokeColor,
    required double strokeWidth,
  }) {
    final w = size.width;
    final h = size.height;
    final linePath = Path();
    final fillPath = Path();

    const steps = 64;
    for (var i = 0; i <= steps; i++) {
      final t = i / steps;
      final x = w * t;
      final envelope = 1.0 - t * 0.25;
      final y =
          baseY +
          math.sin(t * math.pi * 2 * frequency + phaseShift) *
              amplitude *
              envelope;
      if (i == 0) {
        linePath.moveTo(x, y);
        fillPath.moveTo(x, y);
      } else {
        linePath.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }

    fillPath
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [topColor, bottomColor],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(fillPath, fillPaint);

    final strokePaint = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(linePath, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _HeroWavePainter oldDelegate) {
    return oldDelegate.phase != phase;
  }
}

/// Decorative flowing wave divider separating major page sections.
class WaveDivider extends StatelessWidget {
  final double height;

  const WaveDivider({super.key, this.height = 28});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(painter: _WaveDividerPainter()),
    );
  }
}

class _WaveDividerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..moveTo(0, size.height * 0.55);
    const segments = 3;
    final segWidth = size.width / segments;
    for (var i = 0; i < segments; i++) {
      final startX = i * segWidth;
      path.cubicTo(
        startX + segWidth * 0.3,
        size.height * 0.1,
        startX + segWidth * 0.7,
        size.height * 0.95,
        startX + segWidth,
        size.height * 0.5,
      );
    }

    final paint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.transparent,
          WaitWayTheme.rosePrimary.withValues(alpha: 0.45),
          WaitWayTheme.roseAccent.withValues(alpha: 0.45),
          Colors.transparent,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
