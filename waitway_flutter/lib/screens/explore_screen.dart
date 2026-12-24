import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitway_client/waitway_client.dart';

import '../services/waitway_api.dart';
import '../theme/waitway_theme.dart';
import '../widgets/place_card.dart';

/// Explore Places screen with search, category filter, wait sorting, and empty states.
class ExploreScreen extends StatefulWidget {
  final WaitWayApi api;
  final String? initialCategorySlug;
  final String initialQuery;
  final String initialArea;
  final bool initialShortest;
  final ValueChanged<int> onOpenPlace;

  const ExploreScreen({
    super.key,
    required this.api,
    this.initialCategorySlug,
    this.initialQuery = '',
    this.initialArea = '',
    this.initialShortest = true,
    required this.onOpenPlace,
  });

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();
  Timer? _debounce;

  List<Category> _categories = const [];
  List<PlaceSummary> _places = const [];
  String? _selectedCategorySlug;
  String _area = '';
  String _sortBy = 'wait_asc';
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _selectedCategorySlug = widget.initialCategorySlug;
    _searchController.text = widget.initialQuery;
    _area = widget.initialArea.toLowerCase();
    _sortBy = widget.initialShortest ? 'wait_asc' : 'name';
    _loadInitial();
  }

  @override
  void didUpdateWidget(covariant ExploreScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialCategorySlug != oldWidget.initialCategorySlug) {
      _selectedCategorySlug = widget.initialCategorySlug;
      _fetchPlaces();
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadInitial() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        widget.api.getCategories(),
        widget.api.listPlaces(
          query: _searchController.text,
          categorySlug: _selectedCategorySlug,
          sortBy: _sortBy,
        ),
      ]);
      if (!mounted) return;
      setState(() {
        _categories = results[0] as List<Category>;
        _places = results[1] as List<PlaceSummary>;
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

  Future<void> _fetchPlaces() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final places = await widget.api.listPlaces(
        query: _searchController.text,
        categorySlug: _selectedCategorySlug,
        sortBy: _sortBy,
      );
      if (!mounted) return;
      setState(() {
        _places = places;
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

  void _onSearchChanged(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 260), _fetchPlaces);
    setState(() {});
  }

  void _clearFilters() {
    _searchController.clear();
    _area = '';
    _selectedCategorySlug = null;
    _sortBy = 'wait_asc';
    _fetchPlaces();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Explore Places',
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Search counters, filter by sector, and sort by live estimated wait time.',
                          style: TextStyle(
                            color: WaitWayTheme.slateMuted,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton.outlined(
                    tooltip: 'Refresh places',
                    onPressed: _fetchPlaces,
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (_area.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InputChip(
                    label: Text('Area: $_area'),
                    onDeleted: () {
                      setState(() => _area = '');
                    },
                  ),
                ),
              _SearchAndSortRow(
                searchController: _searchController,
                sortBy: _sortBy,
                onSearchChanged: _onSearchChanged,
                onClearSearch: () {
                  _searchController.clear();
                  _fetchPlaces();
                },
                onSortChanged: (value) {
                  setState(() => _sortBy = value);
                  _fetchPlaces();
                },
              ),
              const SizedBox(height: 14),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _CategoryFilterChip(
                      label: 'All sectors',
                      selected: _selectedCategorySlug == null,
                      onTap: () {
                        setState(() => _selectedCategorySlug = null);
                        _fetchPlaces();
                      },
                    ),
                    ..._categories.map((cat) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: _CategoryFilterChip(
                          label: cat.name,
                          icon: WaitWayTheme.iconForCategory(cat.iconKey),
                          selected: _selectedCategorySlug == cat.slug,
                          onTap: () {
                            setState(() => _selectedCategorySlug = cat.slug);
                            _fetchPlaces();
                          },
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: _buildBody(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(
        child: CircularProgressIndicator(color: WaitWayTheme.rosePrimary),
      );
    }
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: WaitWayTheme.coralBusy,
              size: 38,
            ),
            const SizedBox(height: 10),
            Text(
              'Could not load locations: $_error',
              textAlign: TextAlign.center,
              style: const TextStyle(color: WaitWayTheme.softText),
            ),
            const SizedBox(height: 14),
            ElevatedButton.icon(
              onPressed: _fetchPlaces,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    final visiblePlaces = _places
        .where(
          (s) =>
              _area.isEmpty ||
              '${s.place.addressArea} ${s.place.city}'.toLowerCase().contains(
                _area,
              ),
        )
        .toList();
    if (visiblePlaces.isEmpty) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: WaitWayTheme.cardSurface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: WaitWayTheme.glassBorder),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.search_off_rounded,
                  size: 42,
                  color: WaitWayTheme.roseAccent,
                ),
                const SizedBox(height: 14),
                Text(
                  'No matching locations',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Try adjusting your search query or clearing the sector filter.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: WaitWayTheme.slateMuted,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton(
                  onPressed: _clearFilters,
                  child: const Text('Clear all filters'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      color: WaitWayTheme.rosePrimary,
      onRefresh: _fetchPlaces,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final cols = width >= 980 ? 3 : (width >= 640 ? 2 : 1);
          const spacing = 14.0;
          final cardWidth = (width - spacing * (cols - 1)) / cols;

          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Showing ${visiblePlaces.length} location${visiblePlaces.length == 1 ? '' : 's'}',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: WaitWayTheme.slateMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: visiblePlaces.map((summary) {
                    return SizedBox(
                      width: cardWidth,
                      child: PlaceCard(
                        summary: summary,
                        onTap: () => widget.onOpenPlace(summary.place.id!),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SearchAndSortRow extends StatelessWidget {
  final TextEditingController searchController;
  final String sortBy;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final ValueChanged<String> onSortChanged;

  const _SearchAndSortRow({
    required this.searchController,
    required this.sortBy,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 720;

    final searchField = TextField(
      controller: searchController,
      onChanged: onSearchChanged,
      decoration: InputDecoration(
        hintText: 'Search by location name, area, or sector...',
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: WaitWayTheme.rosePrimary,
        ),
        suffixIcon: searchController.text.isNotEmpty
            ? IconButton(
                onPressed: onClearSearch,
                icon: const Icon(Icons.close_rounded),
              )
            : null,
      ),
    );

    final sortPicker = DropdownButtonFormField<String>(
      initialValue: sortBy,
      dropdownColor: WaitWayTheme.cardElevated,
      decoration: const InputDecoration(
        labelText: 'Sort by',
        prefixIcon: Icon(Icons.sort_rounded, color: WaitWayTheme.roseAccent),
      ),
      items: const [
        DropdownMenuItem(value: 'wait_asc', child: Text('Lowest wait first')),
        DropdownMenuItem(value: 'wait_desc', child: Text('Longest wait first')),
        DropdownMenuItem(value: 'recent', child: Text('Recently updated')),
        DropdownMenuItem(value: 'name', child: Text('Name (A–Z)')),
      ],
      onChanged: (value) {
        if (value != null) onSortChanged(value);
      },
    );

    if (isWide) {
      return Row(
        children: [
          Expanded(flex: 3, child: searchField),
          const SizedBox(width: 14),
          Expanded(flex: 2, child: sortPicker),
        ],
      );
    }

    return Column(
      children: [
        searchField,
        const SizedBox(height: 12),
        sortPicker,
      ],
    );
  }
}

class _CategoryFilterChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryFilterChip({
    required this.label,
    this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 15,
              color: selected
                  ? WaitWayTheme.charcoalBackground
                  : WaitWayTheme.rosePrimary,
            ),
            const SizedBox(width: 6),
          ],
          Text(label),
        ],
      ),
      selected: selected,
      showCheckmark: false,
      selectedColor: WaitWayTheme.rosePrimary,
      backgroundColor: WaitWayTheme.cardSurface,
      side: BorderSide(
        color: selected ? WaitWayTheme.rosePrimary : WaitWayTheme.glassBorder,
      ),
      labelStyle: TextStyle(
        color: selected
            ? WaitWayTheme.charcoalBackground
            : WaitWayTheme.softText,
        fontWeight: FontWeight.w600,
        fontSize: 13,
      ),
      onSelected: (_) => onTap(),
    );
  }
}
