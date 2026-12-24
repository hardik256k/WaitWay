// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitway_client/waitway_client.dart';

import '../services/waitway_api.dart';
import '../theme/waitway_theme.dart';
import '../widgets/glass_surface.dart';
import '../widgets/home_search.dart';
import '../widgets/motion_details.dart';
import '../widgets/place_card.dart';
import '../widgets/wave_graphics.dart';

/// WaitWay landing dashboard featuring brand hero, sectors, quieter spots,
/// recent updates, and clear product explanation.
class HomeScreen extends StatefulWidget {
  final WaitWayApi api;
  final VoidCallback onExplorePlaces;
  final ValueChanged<String> onSelectCategory;
  final ValueChanged<int> onOpenPlace;
  final VoidCallback onOpenStaffDemo;
  final void Function(String, String?, String, bool) onSearch;

  const HomeScreen({
    super.key,
    required this.api,
    required this.onExplorePlaces,
    required this.onSelectCategory,
    required this.onOpenPlace,
    required this.onOpenStaffDemo,
    required this.onSearch,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<HomeDashboardData> _dashboardFuture;
  bool _refreshingSamples = false;

  @override
  void initState() {
    super.initState();
    _dashboardFuture = widget.api.getHomeDashboard();
  }

  void _reload() {
    setState(() {
      _dashboardFuture = widget.api.getHomeDashboard();
    });
  }

  Future<void> _refreshSamples() async {
    if (_refreshingSamples) return;
    setState(() => _refreshingSamples = true);
    try {
      final count = await widget.api.refreshDemoSamples();
      if (!mounted) return;
      _reload();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            count == 0
                ? 'Demo samples are already recent.'
                : 'Refreshed $count fictional demo samples.',
          ),
        ),
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not refresh demo samples. Please try again.'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _refreshingSamples = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<HomeDashboardData>(
      future: _dashboardFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const _HomeLoadingView();
        }
        if (snapshot.hasError) {
          return _HomeErrorView(
            message: '${snapshot.error}',
            onRetry: _reload,
          );
        }

        final data = snapshot.data;
        if (data == null) {
          return _HomeErrorView(
            message: 'No dashboard data returned from server.',
            onRetry: _reload,
          );
        }

        final fastest = data.quieterOptions.isNotEmpty
            ? data.quieterOptions.first
            : null;

        return RefreshIndicator(
          color: WaitWayTheme.rosePrimary,
          onRefresh: () async => _reload(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 56),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeroSection(
                        totalPlaces: data.totalPlaces,
                        totalReports: data.totalReports,
                        quieterCount: data.quieterOptions.length,
                        fastestPlaceName: fastest?.place.name,
                        fastestMinutes: fastest?.estimate.estimatedMinutes,
                        onExplorePlaces: widget.onExplorePlaces,
                        onOpenStaffDemo: widget.onOpenStaffDemo,
                      ),
                      const SizedBox(height: 22),
                      HomeSearch(
                        categories: data.categoryOverviews
                            .map((o) => o.category)
                            .toList(),
                        onSearch: widget.onSearch,
                      ),
                      const SizedBox(height: 22),
                      _DemoTransparencyBanner(
                        onRefresh: _refreshSamples,
                        refreshing: _refreshingSamples,
                      ),
                      const SizedBox(height: 26),
                      const WaveDivider(),
                      const SizedBox(height: 22),
                      _SectionHeader(
                        title: 'Explore by Sector',
                        subtitle:
                            'Six everyday service categories tracked with honest wait signals',
                        actionLabel: 'All locations',
                        onAction: widget.onExplorePlaces,
                      ),
                      const SizedBox(height: 16),
                      _CategoryGrid(
                        overviews: data.categoryOverviews,
                        onSelectCategory: widget.onSelectCategory,
                      ),
                      const SizedBox(height: 36),
                      _SectionHeader(
                        title: 'Quieter Options Right Now',
                        subtitle:
                            'Locations with shorter recent reported waits',
                        actionLabel: 'Compare all',
                        onAction: widget.onExplorePlaces,
                      ),
                      const SizedBox(height: 16),
                      if (data.quieterOptions.isEmpty)
                        const _EmptySectionNote(
                          message:
                              'No locations currently have verified quiet timed waits.',
                        )
                      else
                        _ResponsivePlaceGrid(
                          items: data.quieterOptions.take(3).toList(),
                          onOpenPlace: widget.onOpenPlace,
                        ),
                      const SizedBox(height: 36),
                      _SectionHeader(
                        title: 'Recently Updated Locations',
                        subtitle:
                            'Latest community reports, queue timer measurements, and staff updates',
                        actionLabel: 'Browse feed',
                        onAction: widget.onExplorePlaces,
                      ),
                      const SizedBox(height: 16),
                      if (data.recentlyUpdated.isEmpty)
                        const _EmptySectionNote(
                          message:
                              'No recent crowd or timed reports have been submitted yet.',
                        )
                      else
                        _ResponsivePlaceGrid(
                          items: data.recentlyUpdated.take(6).toList(),
                          onOpenPlace: widget.onOpenPlace,
                        ),
                      const SizedBox(height: 40),
                      const WaveDivider(),
                      const SizedBox(height: 24),
                      const _HowWaitWayWorksSection(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _HeroSection extends StatelessWidget {
  final int totalPlaces;
  final int totalReports;
  final int quieterCount;
  final String? fastestPlaceName;
  final int? fastestMinutes;
  final VoidCallback onExplorePlaces;
  final VoidCallback onOpenStaffDemo;

  const _HeroSection({
    required this.totalPlaces,
    required this.totalReports,
    required this.quieterCount,
    required this.fastestPlaceName,
    required this.fastestMinutes,
    required this.onExplorePlaces,
    required this.onOpenStaffDemo,
  });

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 800;

    final copyColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: WaitWayTheme.rosePrimary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: WaitWayTheme.rosePrimary.withValues(alpha: 0.35),
            ),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.bolt_rounded,
                size: 14,
                color: WaitWayTheme.roseSoft,
              ),
              SizedBox(width: 6),
              Flexible(
                child: Text(
                  'Community queue updates',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: WaitWayTheme.roseSoft,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            BrandReveal(child: WaitWayLogoMark(size: isWide ? 74 : 54)),
            const SizedBox(width: 10),
            Flexible(
              child: WaitWayWordmark(
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: isWide ? 54 : 40,
                  height: 1.05,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [
              WaitWayTheme.roseSoft,
              WaitWayTheme.rosePrimary,
              WaitWayTheme.roseAccent,
            ],
          ).createShader(bounds),
          child: Text(
            'Know the wait. Plan your day.',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: isWide ? 28 : 22,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Helping people avoid unnecessary queues through live crowd reports and smarter visit timing.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontSize: 16.5,
            color: WaitWayTheme.softText,
            height: 1.55,
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            GlassShimmer(
              child: ElevatedButton.icon(
                onPressed: onExplorePlaces,
                icon: const Icon(Icons.explore_rounded),
                label: const Text('Explore Places'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 17,
                  ),
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: onOpenStaffDemo,
              icon: const Icon(
                Icons.storefront_rounded,
                color: WaitWayTheme.roseAccent,
              ),
              label: const Text('Staff Demo View'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 17,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 18,
          runSpacing: 10,
          children: [
            _HeroMetric(value: '$totalPlaces', label: 'Tracked locations'),
            _HeroMetric(value: '$totalReports', label: 'Persisted reports'),
            _HeroMetric(value: '$quieterCount', label: 'Low-wait spots now'),
          ],
        ),
      ],
    );

    final artwork = HeroWaveArtwork(
      totalPlaces: totalPlaces,
      quieterCount: quieterCount,
      fastestPlaceName: fastestPlaceName,
      fastestMinutes: fastestMinutes,
    );

    return EntranceMotion(
      child: GlassPanel(
        padding: EdgeInsets.all(isWide ? 34 : 22),
        child: isWide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 6, child: copyColumn),
                  const SizedBox(width: 28),
                  Expanded(flex: 5, child: artwork),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  copyColumn,
                  const SizedBox(height: 24),
                  SizedBox(width: double.infinity, child: artwork),
                ],
              ),
      ),
    );
  }
}

class _HeroMetric extends StatelessWidget {
  final String value;
  final String label;

  const _HeroMetric({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: WaitWayTheme.roseSoft,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: WaitWayTheme.slateMuted,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _DemoTransparencyBanner extends StatelessWidget {
  final VoidCallback onRefresh;
  final bool refreshing;
  const _DemoTransparencyBanner({
    required this.onRefresh,
    required this.refreshing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: WaitWayTheme.charcoalSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: WaitWayTheme.roseAccent.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 18,
                color: WaitWayTheme.roseAccent,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Demo dataset · Locations and sample observations are fictional. Reports you submit are saved to PostgreSQL.',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: WaitWayTheme.softText,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
          TextButton.icon(
            onPressed: refreshing ? null : onRefresh,
            icon: const Icon(Icons.refresh_rounded, size: 16),
            label: Text(
              refreshing ? 'Refreshing samples…' : 'Refresh demo samples',
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onAction;

  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: WaitWayTheme.slateMuted,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        TextButton.icon(
          onPressed: onAction,
          icon: const Icon(Icons.arrow_forward_rounded, size: 16),
          label: Text(actionLabel),
          style: TextButton.styleFrom(
            foregroundColor: WaitWayTheme.rosePrimary,
          ),
        ),
      ],
    );
  }
}

class _CategoryGrid extends StatelessWidget {
  final List<CategoryOverview> overviews;
  final ValueChanged<String> onSelectCategory;

  const _CategoryGrid({
    required this.overviews,
    required this.onSelectCategory,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final cols = width >= 980 ? 3 : (width >= 620 ? 2 : 1);
        const spacing = 14.0;
        final cardWidth = (width - spacing * (cols - 1)) / cols;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: overviews.map((item) {
            return SizedBox(
              width: cardWidth,
              child: _CategoryCard(
                overview: item,
                onTap: () => onSelectCategory(item.category.slug),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _CategoryCard extends StatefulWidget {
  final CategoryOverview overview;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.overview,
    required this.onTap,
  });

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final cat = widget.overview.category;
    final accent = WaitWayTheme.accentForCategory(cat.slug);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        decoration: BoxDecoration(
          color: _hovered
              ? WaitWayTheme.cardElevated.withValues(alpha: .92)
              : WaitWayTheme.cardSurface.withValues(alpha: .68),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .22),
              blurRadius: 18,
              offset: const Offset(0, 7),
            ),
          ],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _hovered
                ? accent.withValues(alpha: 0.6)
                : WaitWayTheme.glassBorder,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          WaitWayTheme.iconForCategory(cat.iconKey),
                          color: accent,
                          size: 22,
                        ),
                      ),
                      const Spacer(),
                      if (widget.overview.lowestWaitMinutes != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: WaitWayTheme.roseSoft.withValues(
                              alpha: 0.12,
                            ),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'From ~${widget.overview.lowestWaitMinutes} min',
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: WaitWayTheme.roseSoft,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    cat.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    cat.hindiName,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: accent.withValues(alpha: 0.9),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    cat.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: WaitWayTheme.slateMuted,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${widget.overview.placeCount} locations · ${widget.overview.quieterCount} quiet right now',
                    style: const TextStyle(
                      fontSize: 12,
                      color: WaitWayTheme.softText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ResponsivePlaceGrid extends StatelessWidget {
  final List<PlaceSummary> items;
  final ValueChanged<int> onOpenPlace;

  const _ResponsivePlaceGrid({
    required this.items,
    required this.onOpenPlace,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final cols = width >= 980 ? 3 : (width >= 640 ? 2 : 1);
        const spacing = 14.0;
        final cardWidth = (width - spacing * (cols - 1)) / cols;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: items.map((summary) {
            return SizedBox(
              width: cardWidth,
              child: PlaceCard(
                summary: summary,
                onTap: () => onOpenPlace(summary.place.id!),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _HowWaitWayWorksSection extends StatelessWidget {
  const _HowWaitWayWorksSection();

  @override
  Widget build(BuildContext context) {
    const steps = [
      (
        icon: Icons.radar_rounded,
        step: '01',
        title: 'Check Honest Wait Signals',
        body:
            'WaitWay separates timed wait estimates from crowd-only taps and marks stale updates (>90 min) as unknown rather than guessing.',
      ),
      (
        icon: Icons.alt_route_rounded,
        step: '02',
        title: 'Switch to Quieter Alternatives',
        body:
            'When a counter spikes, compare nearby places in the same sector offering the same service with verified shorter queues.',
      ),
      (
        icon: Icons.timer_rounded,
        step: '03',
        title: 'Report in 1 Tap or Time Your Wait',
        body:
            'Visitors can tap No / Short / Long queue in English or Hindi, run the Queue Timer, or use the Staff Demo desk to update wait times.',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'How WaitWay Works',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        const Text(
          'Transparent queue estimation designed for speed, honesty, and everyday accessibility',
          style: TextStyle(fontSize: 13.5, color: WaitWayTheme.slateMuted),
        ),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final cols = width >= 900 ? 3 : 1;
            const spacing = 14.0;
            final cardWidth = (width - spacing * (cols - 1)) / cols;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: steps.map((s) {
                return SizedBox(
                  width: cardWidth,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: WaitWayTheme.cardSurface,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: WaitWayTheme.glassBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: WaitWayTheme.rosePrimary.withValues(
                                  alpha: 0.14,
                                ),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(
                                s.icon,
                                color: WaitWayTheme.rosePrimary,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              s.step,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: WaitWayTheme.roseSoft,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          s.title,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          s.body,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: WaitWayTheme.slateMuted,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}

class _EmptySectionNote extends StatelessWidget {
  final String message;

  const _EmptySectionNote({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: WaitWayTheme.cardSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: WaitWayTheme.subtleBorder),
      ),
      child: Text(
        message,
        style: const TextStyle(color: WaitWayTheme.slateMuted),
      ),
    );
  }
}

class _HomeLoadingView extends StatelessWidget {
  const _HomeLoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: WaitWayTheme.rosePrimary),
            SizedBox(height: 16),
            Text(
              'Loading live queue telemetry...',
              style: TextStyle(color: WaitWayTheme.softText),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _HomeErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: WaitWayTheme.cardSurface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: WaitWayTheme.coralBusy.withValues(alpha: 0.4),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.cloud_off_rounded,
                  size: 40,
                  color: WaitWayTheme.coralBusy,
                ),
                const SizedBox(height: 14),
                Text(
                  'Unable to reach WaitWay server',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: WaitWayTheme.slateMuted,
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
