// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../services/waitway_api.dart';
import '../theme/waitway_theme.dart';
import '../widgets/glass_surface.dart';
import '../widgets/motion_details.dart';
import '../widgets/wave_graphics.dart';
import 'account_screen.dart';
import 'explore_screen.dart';
import 'home_screen.dart';
import 'place_detail_screen.dart';
import 'staff_demo_screen.dart';
import 'waitway_assistant.dart';

/// Top-level responsive navigation shell for WaitWay.
class WaitWayShell extends StatefulWidget {
  final WaitWayApi api;

  const WaitWayShell({
    super.key,
    required this.api,
  });

  @override
  State<WaitWayShell> createState() => _WaitWayShellState();
}

class _WaitWayShellState extends State<WaitWayShell> {
  int _tabIndex = 0;
  String? _exploreCategorySlug;
  String _exploreQuery = '';
  String _exploreArea = '';
  bool _exploreShortest = true;
  int? _selectedPlaceId;
  int? _staffPlaceId;
  String? _demoName;

  Future<void> _openAccount() async {
    if (_demoName != null) {
      final signOut = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Hello, $_demoName'),
          content: const Text('This demo profile lasts for this session.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Sign out'),
            ),
          ],
        ),
      );
      if (mounted && signOut == true) setState(() => _demoName = null);
      return;
    }
    final name = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const AccountScreen()),
    );
    if (mounted && name != null) setState(() => _demoName = name);
  }

  void _goToTab(int index) {
    setState(() {
      _tabIndex = index;
      _selectedPlaceId = null;
      if (index != 1) {
        _exploreCategorySlug = null;
      }
    });
  }

  void _searchPlaces(
    String query,
    String? category,
    String area,
    bool shortest,
  ) {
    setState(() {
      _selectedPlaceId = null;
      _exploreCategorySlug = category;
      _exploreQuery = query;
      _exploreArea = area;
      _exploreShortest = shortest;
      _tabIndex = 1;
    });
  }

  void _openExploreWithCategory(String slug) {
    setState(() {
      _selectedPlaceId = null;
      _exploreCategorySlug = slug;
      _exploreQuery = '';
      _exploreArea = '';
      _exploreShortest = true;
      _tabIndex = 1;
    });
  }

  void _openPlace(int placeId) {
    setState(() {
      _selectedPlaceId = placeId;
    });
  }

  void _openStaffForPlace(int placeId) {
    setState(() {
      _selectedPlaceId = null;
      _staffPlaceId = placeId;
      _tabIndex = 2;
    });
  }

  void _openAssistant() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: WaitWayTheme.charcoalSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      constraints: const BoxConstraints(maxWidth: 620),
      builder: (_) =>
          WaitWayAssistant(api: widget.api, onOpenPlace: _openPlace),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 800;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const Positioned.fill(child: RoseBackdrop()),
          SafeArea(
            child: Column(
              children: [
                _TopNavBar(
                  isDesktop: isDesktop,
                  tabIndex: _tabIndex,
                  showingDetail: _selectedPlaceId != null,
                  onSelectTab: _goToTab,
                  onAccount: _openAccount,
                  onAssistant: _openAssistant,
                  accountName: _demoName,
                ),
                Expanded(
                  child: PageReveal(
                    key: ValueKey('view-$_tabIndex-$_selectedPlaceId'),
                    child: _buildCurrentView(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: isDesktop
          ? null
          : NavigationBar(
              backgroundColor: WaitWayTheme.charcoalSurface,
              indicatorColor: WaitWayTheme.rosePrimary.withValues(alpha: 0.2),
              selectedIndex: _tabIndex,
              onDestinationSelected: _goToTab,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(
                    Icons.home_rounded,
                    color: WaitWayTheme.rosePrimary,
                  ),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(
                    Icons.explore_rounded,
                    color: WaitWayTheme.rosePrimary,
                  ),
                  label: 'Explore',
                ),
                NavigationDestination(
                  icon: Icon(Icons.storefront_outlined),
                  selectedIcon: Icon(
                    Icons.storefront_rounded,
                    color: WaitWayTheme.rosePrimary,
                  ),
                  label: 'Staff Demo',
                ),
              ],
            ),
    );
  }

  Widget _buildCurrentView() {
    if (_selectedPlaceId != null) {
      return PlaceDetailScreen(
        api: widget.api,
        placeId: _selectedPlaceId!,
        onBack: () => setState(() => _selectedPlaceId = null),
        onOpenPlace: _openPlace,
        onOpenStaffDemoForPlace: _openStaffForPlace,
      );
    }

    return switch (_tabIndex) {
      1 => ExploreScreen(
        api: widget.api,
        initialCategorySlug: _exploreCategorySlug,
        initialQuery: _exploreQuery,
        initialArea: _exploreArea,
        initialShortest: _exploreShortest,
        onOpenPlace: _openPlace,
      ),
      2 => StaffDemoScreen(
        api: widget.api,
        initialPlaceId: _staffPlaceId,
        onOpenPlace: _openPlace,
      ),
      _ => HomeScreen(
        api: widget.api,
        onExplorePlaces: () => _goToTab(1),
        onSelectCategory: _openExploreWithCategory,
        onOpenPlace: _openPlace,
        onOpenStaffDemo: () => _goToTab(2),
        onSearch: _searchPlaces,
      ),
    };
  }
}

class _TopNavBar extends StatelessWidget {
  final bool isDesktop;
  final int tabIndex;
  final bool showingDetail;
  final ValueChanged<int> onSelectTab;
  final VoidCallback onAccount;
  final VoidCallback onAssistant;
  final String? accountName;

  const _TopNavBar({
    required this.isDesktop,
    required this.tabIndex,
    required this.showingDetail,
    required this.onSelectTab,
    required this.onAccount,
    required this.onAssistant,
    required this.accountName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xEE171717),
        border: Border(
          bottom: BorderSide(color: WaitWayTheme.glassBorder),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                InkWell(
                  onTap: () => onSelectTab(0),
                  borderRadius: BorderRadius.circular(14),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const WaitWayLogoMark(size: 44),
                      const SizedBox(width: 11),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          WaitWayWordmark(
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.4,
                                ),
                          ),
                          if (isDesktop)
                            const Text(
                              'Know the wait. Plan your day.',
                              style: TextStyle(
                                fontSize: 11,
                                color: WaitWayTheme.roseSoft,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (isDesktop) const Spacer(),
                if (isDesktop)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _NavPillButton(
                        label: 'Home',
                        icon: Icons.home_rounded,
                        active: !showingDetail && tabIndex == 0,
                        onTap: () => onSelectTab(0),
                      ),
                      const SizedBox(width: 8),
                      _NavPillButton(
                        label: 'Explore Places',
                        icon: Icons.explore_rounded,
                        active: !showingDetail && tabIndex == 1,
                        onTap: () => onSelectTab(1),
                      ),
                      const SizedBox(width: 8),
                      _NavPillButton(
                        label: 'Staff Demo',
                        icon: Icons.storefront_rounded,
                        active: !showingDetail && tabIndex == 2,
                        onTap: () => onSelectTab(2),
                      ),
                    ],
                  ),
                if (!isDesktop) const Spacer(),
                IconButton(
                  tooltip: 'WaitWay Assistant',
                  onPressed: onAssistant,
                  icon: const Icon(
                    Icons.auto_awesome_rounded,
                    color: WaitWayTheme.rosePrimary,
                  ),
                ),
                if (isDesktop) const SizedBox(width: 10),
                if (isDesktop)
                  _NavPillButton(
                    label: accountName == null ? 'Log in' : 'Profile',
                    icon: Icons.account_circle_outlined,
                    active: accountName != null,
                    onTap: onAccount,
                  )
                else ...[
                  IconButton(
                    tooltip: accountName == null
                        ? 'Log in or sign up'
                        : 'Profile',
                    onPressed: onAccount,
                    icon: const Icon(Icons.account_circle_outlined),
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

class _NavPillButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  const _NavPillButton({
    required this.label,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: active
                ? WaitWayTheme.rosePrimary.withValues(alpha: 0.16)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: active
                  ? WaitWayTheme.rosePrimary.withValues(alpha: 0.55)
                  : Colors.transparent,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16,
                color: active
                    ? WaitWayTheme.rosePrimary
                    : WaitWayTheme.softText,
              ),
              const SizedBox(width: 7),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w600,
                  color: active ? WaitWayTheme.iceWhite : WaitWayTheme.softText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
