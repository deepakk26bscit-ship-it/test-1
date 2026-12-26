import 'package:flutter/material.dart';

import '../data/measurement_systems.dart';
import '../models/measurement_system.dart';
import '../state/saved_measurements_store.dart';
import '../theme/measora_theme.dart';
import '../widgets/responsive_layout.dart';
import 'measurement_detail_screen.dart';

class _BrowseCategory {
  const _BrowseCategory({
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String name;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class _UnitEntry {
  const _UnitEntry({required this.system, required this.unit});

  final MeasurementSystem system;
  final MeasurementUnit unit;
}

const List<_BrowseCategory> _coreCategories = [
  _BrowseCategory(
    name: 'Length',
    subtitle: 'Span, stride & craft',
    icon: Icons.straighten_rounded,
    color: MeasoraTheme.terracotta,
  ),
  _BrowseCategory(
    name: 'Weight',
    subtitle: 'Seeds, stones & balance',
    icon: Icons.balance_outlined,
    color: MeasoraTheme.peacockTeal,
  ),
  _BrowseCategory(
    name: 'Volume',
    subtitle: 'Vessels, grain & pour',
    icon: Icons.local_drink_outlined,
    color: Color(0xFF3A5A78),
  ),
  _BrowseCategory(
    name: 'Time',
    subtitle: 'Sun, water & watches',
    icon: Icons.schedule_outlined,
    color: MeasoraTheme.antiqueBrass,
  ),
];

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  String _selectedCategory = 'All';
  String _selectedRegion = 'All Regions';
  String _selectedPeriod = 'All Periods';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  int get _activeFilterCount {
    var count = 0;
    if (_selectedCategory != 'All') count++;
    if (_selectedRegion != 'All Regions') count++;
    if (_selectedPeriod != 'All Periods') count++;
    return count;
  }

  List<_UnitEntry> get _allEntries {
    final entries = <_UnitEntry>[];
    for (final system in kMeasurementSystems) {
      for (final unit in system.units) {
        entries.add(_UnitEntry(system: system, unit: unit));
      }
    }
    return entries;
  }

  List<_UnitEntry> get _filteredEntries {
    final query = _searchQuery.trim().toLowerCase();
    return _allEntries.where((entry) {
      final matchesCategory = _selectedCategory == 'All' ||
          entry.unit.category == _selectedCategory;
      final matchesRegion = _selectedRegion == 'All Regions' ||
          entry.system.region == _selectedRegion;
      final matchesPeriod = _selectedPeriod == 'All Periods' ||
          entry.system.period == _selectedPeriod;
      final matchesQuery = query.isEmpty ||
          entry.unit.name.toLowerCase().contains(query) ||
          entry.system.name.toLowerCase().contains(query) ||
          entry.system.region.toLowerCase().contains(query) ||
          entry.system.period.toLowerCase().contains(query) ||
          entry.unit.category.toLowerCase().contains(query);
      return matchesCategory && matchesRegion && matchesPeriod && matchesQuery;
    }).toList();
  }

  void _openFilterSheet() {
    final theme = Theme.of(context);
    var tempCategory = _selectedCategory;
    var tempRegion = _selectedRegion;
    var tempPeriod = _selectedPeriod;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 4, 24, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text('Filters', style: theme.textTheme.titleLarge),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          setModalState(() {
                            tempCategory = 'All';
                            tempRegion = 'All Regions';
                            tempPeriod = 'All Periods';
                          });
                        },
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('Measurement Type', style: theme.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: kMeasurementCategories
                        .map(
                          (cat) => ChoiceChip(
                            label: Text(cat),
                            selected: tempCategory == cat,
                            onSelected: (_) =>
                                setModalState(() => tempCategory = cat),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  Text('Region', style: theme.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: kMeasurementRegions
                        .map(
                          (reg) => ChoiceChip(
                            label: Text(reg),
                            selected: tempRegion == reg,
                            onSelected: (_) =>
                                setModalState(() => tempRegion = reg),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  Text('Historical Period', style: theme.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: kHistoricalPeriods
                        .map(
                          (period) => ChoiceChip(
                            label: Text(period),
                            selected: tempPeriod == period,
                            onSelected: (_) =>
                                setModalState(() => tempPeriod = period),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        setState(() {
                          _selectedCategory = tempCategory;
                          _selectedRegion = tempRegion;
                          _selectedPeriod = tempPeriod;
                        });
                        Navigator.of(context).pop();
                      },
                      child: const Text('Apply Filters'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  int _countForCategory(String category) {
    return _allEntries.where((entry) => entry.unit.category == category).length;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleCategory(String category) {
    setState(() {
      _selectedCategory = _selectedCategory == category ? 'All' : category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final results = _filteredEntries;

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Browse',
                      style: theme.textTheme.headlineMedium,
                    ),
                    const Spacer(),
                    OutlinedButton.icon(
                      onPressed: _openFilterSheet,
                      icon: const Icon(Icons.tune_rounded, size: 18),
                      label: Text(
                        _activeFilterCount == 0
                            ? 'Filters'
                            : 'Filters ($_activeFilterCount)',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Explore traditional units by length, weight, volume, and time.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search units, regions, or systems...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            tooltip: 'Clear search',
                            icon: const Icon(Icons.close_rounded),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: theme.cardTheme.color,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: theme.colorScheme.outlineVariant,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: theme.colorScheme.outlineVariant,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
          sliver: SliverToBoxAdapter(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final columns = ResponsiveLayout.browseGridColumns(
                  constraints.maxWidth,
                );
                final ratio = ResponsiveLayout.browseGridAspectRatio(
                  constraints.maxWidth,
                );
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _coreCategories.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: ratio,
                  ),
                  itemBuilder: (context, index) {
                    final category = _coreCategories[index];
                    final isSelected = _selectedCategory == category.name;
                    final count = _countForCategory(category.name);
                    return _CategoryCard(
                      category: category,
                      count: count,
                      isSelected: isSelected,
                      onTap: () => _toggleCategory(category.name),
                    );
                  },
                );
              },
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
          sliver: SliverToBoxAdapter(
            child: SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: kMeasurementRegions.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final region = kMeasurementRegions[index];
                  final isSelected = region == _selectedRegion;
                  return FilterChip(
                    avatar: Icon(
                      Icons.place_outlined,
                      size: 14,
                      color: isSelected
                          ? theme.colorScheme.secondary
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                    label: Text(region),
                    selected: isSelected,
                    selectedColor:
                        theme.colorScheme.secondary.withValues(alpha: 0.14),
                    showCheckmark: false,
                    onSelected: (_) {
                      setState(() => _selectedRegion = region);
                    },
                  );
                },
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                Text(
                  _selectedCategory == 'All'
                      ? 'All Traditional Units'
                      : '$_selectedCategory Units',
                  style: theme.textTheme.titleLarge,
                ),
                const Spacer(),
                if (_selectedCategory != 'All' ||
                    _selectedRegion != 'All Regions' ||
                    _selectedPeriod != 'All Periods')
                  TextButton(
                    onPressed: () => setState(() {
                      _selectedCategory = 'All';
                      _selectedRegion = 'All Regions';
                      _selectedPeriod = 'All Periods';
                    }),
                    child: const Text('Show All'),
                  )
                else
                  Text(
                    '${results.length} units',
                    style: theme.textTheme.bodySmall,
                  ),
              ],
            ),
          ),
        ),
        if (results.isEmpty)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
            sliver: SliverToBoxAdapter(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: 36,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'No matching measurements found',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Try another category or clear your search term.',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
            sliver: SliverList.separated(
              itemCount: results.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final entry = results[index];
                return _BrowseUnitTile(
                  entry: entry,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => MeasurementDetailScreen(
                          system: entry.system,
                          unit: entry.unit,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  final _BrowseCategory category;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      color: isSelected
          ? category.color.withValues(alpha: 0.14)
          : theme.cardTheme.color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected ? category.color : theme.colorScheme.outlineVariant,
          width: isSelected ? 1.8 : 1.0,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: category.color.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(
                      category.icon,
                      color: category.color,
                      size: 20,
                    ),
                  ),
                  Text(
                    '$count',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: category.color,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    category.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BrowseUnitTile extends StatelessWidget {
  const _BrowseUnitTile({
    required this.entry,
    required this.onTap,
  });

  final _UnitEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: entry.system.accentColor.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  entry.system.icon,
                  color: entry.system.accentColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.unit.name,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${entry.system.region} • ${entry.unit.category}',
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      entry.unit.modernComparison,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: entry.system.accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  entry.unit.metricEquivalent,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: entry.system.accentColor,
                  ),
                ),
              ),
              IconButton(
                tooltip: SavedMeasurementsScope.of(context)
                        .isSaved(entry.system, entry.unit)
                    ? 'Remove from collection'
                    : 'Save to collection',
                icon: Icon(
                  SavedMeasurementsScope.of(context)
                          .isSaved(entry.system, entry.unit)
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  size: 20,
                  color: SavedMeasurementsScope.of(context)
                          .isSaved(entry.system, entry.unit)
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurfaceVariant,
                ),
                onPressed: () {
                  SavedMeasurementsScope.of(context)
                      .toggle(entry.system, entry.unit);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
