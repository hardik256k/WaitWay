// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:waitway_client/waitway_client.dart';

import 'glass_surface.dart';

/// Search inputs are carried into Explore so results remain editable there.
class HomeSearch extends StatefulWidget {
  final List<Category> categories;
  final void Function(
    String query,
    String? category,
    String area,
    bool shortest,
  )
  onSearch;
  const HomeSearch({
    super.key,
    required this.categories,
    required this.onSearch,
  });

  @override
  State<HomeSearch> createState() => _HomeSearchState();
}

class _HomeSearchState extends State<HomeSearch> {
  final _query = TextEditingController();
  final _area = TextEditingController();
  String? _category;
  bool _shortest = true;

  @override
  void dispose() {
    _query.dispose();
    _area.dispose();
    super.dispose();
  }

  void _search() => widget.onSearch(
    _query.text.trim(),
    _category,
    _area.text.trim(),
    _shortest,
  );

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Find a place near you',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final fields = <Widget>[
                TextField(
                  controller: _query,
                  onSubmitted: (_) => _search(),
                  decoration: const InputDecoration(
                    hintText: 'Place or service',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
                DropdownButtonFormField<String?>(
                  initialValue: _category,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    prefixIcon: Icon(Icons.grid_view_rounded),
                  ),
                  items: [
                    const DropdownMenuItem<String?>(
                      value: null,
                      child: Text('All categories'),
                    ),
                    ...widget.categories.map(
                      (c) => DropdownMenuItem<String?>(
                        value: c.slug,
                        child: Text(c.name, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                  ],
                  onChanged: (value) => setState(() => _category = value),
                ),
                TextField(
                  controller: _area,
                  onSubmitted: (_) => _search(),
                  decoration: const InputDecoration(
                    hintText: 'City or area',
                    prefixIcon: Icon(Icons.location_on_outlined),
                  ),
                ),
              ];
              if (constraints.maxWidth < 760) {
                return Column(
                  children: [
                    for (final field in fields) ...[
                      field,
                      const SizedBox(height: 10),
                    ],
                  ],
                );
              }
              return Row(
                children: [
                  for (int i = 0; i < fields.length; i++) ...[
                    if (i > 0) const SizedBox(width: 12),
                    Expanded(child: fields[i]),
                  ],
                ],
              );
            },
          ),
          Wrap(
            spacing: 16,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              FilterChip(
                label: const Text('Shortest wait first'),
                selected: _shortest,
                onSelected: (value) => setState(() => _shortest = value),
              ),
              ElevatedButton.icon(
                onPressed: _search,
                icon: const Icon(Icons.arrow_forward_rounded),
                label: const Text('Find places'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
