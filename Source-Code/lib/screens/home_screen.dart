import 'package:flutter/material.dart';

import '../data/measurement_systems.dart';
import '../models/measurement_system.dart';
import '../state/learning_progress_store.dart';
import '../state/saved_measurements_store.dart';
import '../theme/measora_theme.dart';
import '../widgets/empty_state_card.dart';
import '../widgets/heritage_pattern.dart';
import '../widgets/responsive_layout.dart';
import 'browse_screen.dart';
import 'glossary_screen.dart';
import 'measurement_detail_screen.dart';
import 'quiz_screen.dart';
import 'saved_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    this.onShowTour,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback? onShowTour;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;
  String _selectedCategory = 'All';
  String _selectedRegion = 'All Regions';
  String _selectedPeriod = 'All Periods';
  String _systemSearchQuery = '';
  int _spotlightOffset = 0;
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _systemSearchController = TextEditingController();

  int get _spotlightIndex =>
      (_dailySpotlightIndex() + _spotlightOffset) % kUnitSpotlights.length;

  int _dailySpotlightIndex() {
    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
    return dayOfYear % kUnitSpotlights.length;
  }

  String _formattedToday() {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final now = DateTime.now();
    return '${months[now.month - 1]} ${now.day}';
  }

  List<MeasurementSystem> get _filteredSystems {
    final query = _systemSearchQuery.trim().toLowerCase();
    return kMeasurementSystems.where((system) {
      final matchesCategory = _selectedCategory == 'All' ||
          system.categories.contains(_selectedCategory);
      final matchesRegion = _selectedRegion == 'All Regions' ||
          system.region == _selectedRegion;
      final matchesPeriod = _selectedPeriod == 'All Periods' ||
          system.period == _selectedPeriod;
      final matchesQuery = query.isEmpty ||
          system.name.toLowerCase().contains(query) ||
          system.region.toLowerCase().contains(query) ||
          system.period.toLowerCase().contains(query) ||
          system.categories.any(
            (category) => category.toLowerCase().contains(query),
          ) ||
          system.units.any(
            (unit) => unit.name.toLowerCase().contains(query),
          );
      return matchesCategory && matchesRegion && matchesPeriod && matchesQuery;
    }).toList();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _systemSearchController.dispose();
    super.dispose();
  }

  void _cycleSpotlight() {
    setState(() {
      _spotlightOffset = (_spotlightOffset + 1) % kUnitSpotlights.length;
    });
  }

  void _scrollToSystems() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        340,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _openUnitDetail(MeasurementSystem system, MeasurementUnit unit) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MeasurementDetailScreen(
          system: system,
          unit: unit,
        ),
      ),
    );
  }

  void _openSpotlightDetail(UnitSpotlight spotlight) {
    final system = kMeasurementSystems.firstWhere(
      (item) => item.id == spotlight.systemId,
    );
    final unit = system.units.firstWhere(
      (item) => item.name == spotlight.targetUnitName,
    );
    _openUnitDetail(system, unit);
  }

  void _openSystemSheet(MeasurementSystem system) {
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.62,
          minChildSize: 0.42,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, controller) {
            return ListView(
              controller: controller,
              padding: const EdgeInsets.fromLTRB(24, 4, 24, 32),
              children: [
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: system.accentColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        system.icon,
                        color: system.accentColor,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            system.name,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${system.region} • ${system.era}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  system.summary,
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.45),
                ),
                const SizedBox(height: 20),
                Text(
                  'Notable Units',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                ...system.units.map(
                  (unit) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Material(
                      color: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(16),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          _openUnitDetail(system, unit);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    unit.name,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: system.accentColor.withValues(
                                            alpha: 0.14,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(999),
                                        ),
                                        child: Text(
                                          unit.metricEquivalent,
                                          style: theme.textTheme.labelMedium
                                              ?.copyWith(
                                            color: system.accentColor,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Icon(
                                        Icons.chevron_right_rounded,
                                        size: 18,
                                        color:
                                            theme.colorScheme.onSurfaceVariant,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                unit.originNote,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = ResponsiveLayout.isWide(context);
    final activeBody = ResponsiveContentFrame(
      child: switch (_selectedTab) {
        0 => _buildHomeBody(context),
        1 => const BrowseScreen(),
        2 => const GlossaryScreen(),
        3 => SavedScreen(
            onBrowseTap: () => setState(() => _selectedTab = 1),
            onHomeTap: () => setState(() => _selectedTab = 0),
          ),
        _ => _buildHomeBody(context),
      },
    );

    if (isWide) {
      return Scaffold(
        body: SafeArea(
          child: Row(
            children: [
              NavigationRail(
                selectedIndex: _selectedTab,
                onDestinationSelected: (index) {
                  setState(() => _selectedTab = index);
                },
                labelType: NavigationRailLabelType.all,
                backgroundColor: Theme.of(context).cardTheme.color,
                leading: Padding(
                  padding: const EdgeInsets.only(top: 12, bottom: 16),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.straighten_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
                destinations: const [
                  NavigationRailDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home_rounded),
                    label: Text('Home'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.grid_view_outlined),
                    selectedIcon: Icon(Icons.grid_view_rounded),
                    label: Text('Browse'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.menu_book_outlined),
                    selectedIcon: Icon(Icons.menu_book_rounded),
                    label: Text('Glossary'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.bookmark_border_rounded),
                    selectedIcon: Icon(Icons.bookmark_rounded),
                    label: Text('Saved'),
                  ),
                ],
                trailing: Expanded(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: IconButton(
                        tooltip: 'Open Settings',
                        icon: const Icon(Icons.settings_outlined),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  SettingsScreen(onShowTour: widget.onShowTour),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              const VerticalDivider(width: 1),
              Expanded(child: activeBody),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: SafeArea(child: activeBody),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (index) {
          setState(() => _selectedTab = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view_rounded),
            label: 'Browse',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Glossary',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Saved',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeBody(BuildContext context) {
    final theme = Theme.of(context);
    final spotlight = kUnitSpotlights[_spotlightIndex];
    final systems = _filteredSystems;

    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          sliver: SliverToBoxAdapter(
            child: _HeaderBar(
              isDarkMode: widget.isDarkMode,
              onToggleTheme: widget.onToggleTheme,
              onShowTour: widget.onShowTour,
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
          sliver: SliverToBoxAdapter(
            child: _HeroWelcomeCard(onExploreTap: _scrollToSystems),
          ),
        ),
        const SliverPadding(
          padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
          sliver: SliverToBoxAdapter(
            child: _CultureIntroCard(),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          sliver: SliverToBoxAdapter(
            child: _UnitSpotlightCard(
              spotlight: spotlight,
              dateLabel: _formattedToday(),
              isDailyPick: _spotlightOffset == 0,
              onNextTap: _cycleSpotlight,
              onTap: () => _openSpotlightDetail(spotlight),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                Icon(
                  Icons.wb_sunny_outlined,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Text(
                  'DAILY LIFE EXAMPLES',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.9,
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 126,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: _dailyLifeSnapshots.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final snapshot = _dailyLifeSnapshots[index];
                return _DailyLifeCard(
                  snapshot: snapshot,
                  onTap: () {
                    final system = kMeasurementSystems.firstWhere(
                      (item) => item.id == snapshot.systemId,
                    );
                    final unit = system.units.firstWhere(
                      (item) => item.name == snapshot.unitName,
                    );
                    _openUnitDetail(system, unit);
                  },
                );
              },
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          sliver: SliverToBoxAdapter(
            child: _LearningProgressCard(),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
          sliver: SliverToBoxAdapter(
            child: _ReviewQuizCard(
              onStartTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const QuizScreen(),
                  ),
                );
              },
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
          sliver: SliverToBoxAdapter(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Traditional Systems',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '${systems.length} shown',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          sliver: SliverToBoxAdapter(
            child: TextField(
              controller: _systemSearchController,
              onChanged: (value) {
                setState(() => _systemSearchQuery = value);
              },
              decoration: InputDecoration(
                hintText: 'Search systems by name, region, or category...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _systemSearchQuery.isNotEmpty
                    ? IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _systemSearchController.clear();
                          setState(() => _systemSearchQuery = '');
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
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: kMeasurementCategories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = kMeasurementCategories[index];
                final isSelected = category == _selectedCategory;
                return ChoiceChip(
                  label: Text(category),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() => _selectedCategory = category);
                  },
                );
              },
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 8)),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 42,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: kMeasurementRegions.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final region = kMeasurementRegions[index];
                final isSelected = region == _selectedRegion;
                return FilterChip(
                  avatar: Icon(
                    Icons.place_outlined,
                    size: 15,
                    color: isSelected
                        ? theme.colorScheme.secondary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                  label: Text(region),
                  selected: isSelected,
                  selectedColor:
                      theme.colorScheme.secondary.withValues(alpha: 0.14),
                  checkmarkColor: theme.colorScheme.secondary,
                  showCheckmark: false,
                  onSelected: (_) {
                    setState(() {
                      _selectedRegion =
                          _selectedRegion == region ? 'All Regions' : region;
                    });
                  },
                );
              },
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 8)),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 42,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: kHistoricalPeriods.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final period = kHistoricalPeriods[index];
                final isSelected = period == _selectedPeriod;
                return FilterChip(
                  avatar: Icon(
                    Icons.history_edu_outlined,
                    size: 15,
                    color: isSelected
                        ? theme.colorScheme.tertiary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                  label: Text(period),
                  selected: isSelected,
                  selectedColor:
                      theme.colorScheme.tertiary.withValues(alpha: 0.16),
                  showCheckmark: false,
                  onSelected: (_) {
                    setState(() {
                      _selectedPeriod =
                          _selectedPeriod == period ? 'All Periods' : period;
                    });
                  },
                );
              },
            ),
          ),
        ),
        if (systems.isEmpty)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
            sliver: SliverToBoxAdapter(
              child: EmptyStateCard(
                icon: Icons.search_off_rounded,
                title: 'No measurement systems match',
                message:
                    'We couldn’t find any systems matching your current search and filters.',
                tips: const [
                  'Try "South Asia"',
                  'Try "Length"',
                  'Try "Ancient"',
                ],
                primaryLabel: 'Reset filters',
                primaryIcon: Icons.restart_alt_rounded,
                onPrimaryTap: () {
                  _systemSearchController.clear();
                  setState(() {
                    _systemSearchQuery = '';
                    _selectedCategory = 'All';
                    _selectedRegion = 'All Regions';
                    _selectedPeriod = 'All Periods';
                  });
                },
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
            sliver: SliverList.separated(
              itemCount: systems.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final system = systems[index];
                return _SystemCard(
                  system: system,
                  onTap: () => _openSystemSheet(system),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _HeaderBar extends StatelessWidget {
  const _HeaderBar({
    required this.isDarkMode,
    required this.onToggleTheme,
    this.onShowTour,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback? onShowTour;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(13),
          ),
          child: const Icon(
            Icons.straighten_rounded,
            color: Colors.white,
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Measora',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
              Text(
                'Heritage measures, reimagined',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        if (onShowTour != null) ...[
          IconButton(
            tooltip: 'App tour',
            onPressed: onShowTour,
            icon: const Icon(Icons.help_outline_rounded),
          ),
          const SizedBox(width: 4),
        ],
        IconButton.filledTonal(
          tooltip: isDarkMode ? 'Switch to light theme' : 'Switch to dark theme',
          onPressed: onToggleTheme,
          icon: Icon(
            isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
          ),
        ),
        const SizedBox(width: 4),
        IconButton(
          tooltip: 'Settings',
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => SettingsScreen(onShowTour: onShowTour),
              ),
            );
          },
          icon: const Icon(Icons.settings_outlined),
        ),
      ],
    );
  }
}

class _HeroWelcomeCard extends StatelessWidget {
  const _HeroWelcomeCard({required this.onExploreTap});

  final VoidCallback onExploreTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            MeasoraTheme.terracotta,
            MeasoraTheme.deepClay,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: MeasoraTheme.terracotta.withValues(alpha: 0.24),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: HeritagePatternOverlay(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'WELCOME TO MEASORA',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Discover how the world once measured time, land, and craft.',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  height: 1.24,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Explore traditional systems from South Asia, East Asia, the Mediterranean, and the open seas — all ready offline.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.92),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 12,
                runSpacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  FilledButton.icon(
                    onPressed: onExploreTap,
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: MeasoraTheme.deepClay,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                    ),
                    icon: const Icon(Icons.explore_rounded, size: 18),
                    label: const Text(
                      'Explore Systems',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const _HeroStatPill(label: '7 Regions'),
                  const _HeroStatPill(label: '24 Units'),
                  const _HeroStatPill(label: 'Sample Data'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CultureIntroCard extends StatelessWidget {
  const _CultureIntroCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.public_outlined,
                  size: 18,
                  color: theme.colorScheme.tertiary,
                ),
                const SizedBox(width: 6),
                Text(
                  'WHY IT MATTERS',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.tertiary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.9,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Every measure carries a story of place.',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Long before global standards, communities measured the world with what they knew best—the span of an arm, the weight of a seed, or the land plowed in a day. Exploring these units reveals how local craft, farming, architecture, and daily language grew together.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.52,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: const [
                _IntroPillarTag(
                  icon: Icons.pan_tool_alt_outlined,
                  label: 'Body & Craft',
                ),
                _IntroPillarTag(
                  icon: Icons.agriculture_outlined,
                  label: 'Land & Harvest',
                ),
                _IntroPillarTag(
                  icon: Icons.forum_outlined,
                  label: 'Language & Trade',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroPillarTag extends StatelessWidget {
  const _IntroPillarTag({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: theme.colorScheme.primary),
          const SizedBox(width: 5),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyLifeSnapshot {
  const _DailyLifeSnapshot({
    required this.setting,
    required this.unitName,
    required this.systemId,
    required this.example,
    required this.icon,
    required this.color,
  });

  final String setting;
  final String unitName;
  final String systemId;
  final String example;
  final IconData icon;
  final Color color;
}

const List<_DailyLifeSnapshot> _dailyLifeSnapshots = [
  _DailyLifeSnapshot(
    setting: 'Village Bazaar',
    unitName: 'Hasta',
    systemId: 'indian',
    example: 'Weavers measure handloom fabric and garlands by forearm.',
    icon: Icons.storefront_outlined,
    color: MeasoraTheme.terracotta,
  ),
  _DailyLifeSnapshot(
    setting: 'Home Kitchen',
    unitName: 'Gō',
    systemId: 'japanese',
    example: 'One wooden cup scoops the exact rice portion for a meal.',
    icon: Icons.rice_bowl_outlined,
    color: MeasoraTheme.peacockTeal,
  ),
  _DailyLifeSnapshot(
    setting: 'Stone Quarry',
    unitName: 'Royal Cubit',
    systemId: 'egyptian',
    example: 'Masons align blocks using carved granite master rods.',
    icon: Icons.architecture_outlined,
    color: MeasoraTheme.antiqueBrass,
  ),
  _DailyLifeSnapshot(
    setting: 'Open Harbor',
    unitName: 'Fathom',
    systemId: 'maritime',
    example: 'Sailors count arm-spans of rope to sound water depth.',
    icon: Icons.sailing_outlined,
    color: Color(0xFF235B6E),
  ),
];

class _DailyLifeCard extends StatelessWidget {
  const _DailyLifeCard({
    required this.snapshot,
    required this.onTap,
  });

  final _DailyLifeSnapshot snapshot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 224,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: snapshot.color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Icon(
                        snapshot.icon,
                        size: 16,
                        color: snapshot.color,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        snapshot.setting,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: snapshot.color,
                        ),
                      ),
                    ),
                    Text(
                      snapshot.unitName,
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                Text(
                  snapshot.example,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface,
                    height: 1.4,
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

class _LearningProgressCard extends StatelessWidget {
  const _LearningProgressCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = LearningProgressScope.of(context);
    final saved = SavedMeasurementsScope.of(context);
    final totalUnits = kMeasurementSystems.fold<int>(
      0,
      (sum, system) => sum + system.units.length,
    );
    final ratio = totalUnits == 0
        ? 0.0
        : (progress.exploredCount / totalUnits).clamp(0.0, 1.0);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.insights_rounded,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Text(
                  'YOUR PROGRESS',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.9,
                  ),
                ),
                const Spacer(),
                Text(
                  '${progress.exploredCount} / $totalUnits explored',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: ratio,
                minHeight: 7,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _ProgressStatTile(
                    icon: Icons.explore_outlined,
                    label: 'Topics Explored',
                    value: '${progress.exploredCount}',
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ProgressStatTile(
                    icon: Icons.quiz_outlined,
                    label: 'Quizzes Done',
                    value: progress.quizzesCompleted == 0
                        ? '0'
                        : '${progress.quizzesCompleted} (${progress.bestQuizPercent}%)',
                    color: theme.colorScheme.secondary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ProgressStatTile(
                    icon: Icons.bookmark_outline_rounded,
                    label: 'Saved',
                    value: '${saved.count}',
                    color: theme.colorScheme.tertiary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressStatTile extends StatelessWidget {
  const _ProgressStatTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(height: 6),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: theme.colorScheme.onSurface,
            ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewQuizCard extends StatelessWidget {
  const _ReviewQuizCard({required this.onStartTap});

  final VoidCallback onStartTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.secondary.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
          color: theme.colorScheme.secondary.withValues(alpha: 0.28),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: theme.colorScheme.secondary.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.quiz_outlined,
                color: theme.colorScheme.secondary,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Review Quiz',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Test what you’ve learned with 5 short questions.',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            FilledButton.tonal(
              onPressed: onStartTap,
              child: const Text('Start'),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroStatPill extends StatelessWidget {
  const _HeroStatPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _UnitSpotlightCard extends StatelessWidget {
  const _UnitSpotlightCard({
    required this.spotlight,
    required this.dateLabel,
    required this.isDailyPick,
    required this.onNextTap,
    required this.onTap,
  });

  final UnitSpotlight spotlight;
  final String dateLabel;
  final bool isDailyPick;
  final VoidCallback onNextTap;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final system = kMeasurementSystems.firstWhere(
      (item) => item.id == spotlight.systemId,
    );
    final unit = system.units.firstWhere(
      (item) => item.name == spotlight.targetUnitName,
    );
    final savedStore = SavedMeasurementsScope.of(context);
    final isSaved = savedStore.isSaved(system, unit);

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
          color: theme.colorScheme.secondary.withValues(alpha: 0.4),
          width: 1.4,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color:
                          theme.colorScheme.secondary.withValues(alpha: 0.13),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.auto_awesome_outlined,
                          size: 14,
                          color: theme.colorScheme.secondary,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          isDailyPick
                              ? "TODAY'S FEATURE • $dateLabel"
                              : 'FEATURED MEASUREMENT',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.secondary,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: isSaved
                        ? 'Remove from collection'
                        : 'Save to collection',
                    visualDensity: VisualDensity.compact,
                    icon: Icon(
                      isSaved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      size: 20,
                      color: isSaved
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                    onPressed: () => savedStore.toggle(system, unit),
                  ),
                  TextButton.icon(
                    onPressed: onNextTap,
                    icon: const Icon(Icons.refresh_rounded, size: 16),
                    label: const Text('Another'),
                    style: TextButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Expanded(
                    child: Text(
                      spotlight.unitName,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Text(
                    spotlight.equivalent,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${system.region} • ${spotlight.systemName}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                spotlight.story,
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    'Read history & cultural context',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 16,
                    color: theme.colorScheme.primary,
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

class _SystemCard extends StatelessWidget {
  const _SystemCard({
    required this.system,
    required this.onTap,
  });

  final MeasurementSystem system;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: system.accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  system.icon,
                  color: system.accentColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      system.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.secondary
                                .withValues(alpha: 0.11),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.place_outlined,
                                size: 12,
                                color: theme.colorScheme.secondary,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                system.region,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.secondary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            system.era,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      system.summary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.38),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: system.categories
                          .map(
                            (category) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: system.accentColor.withValues(
                                  alpha: 0.10,
                                ),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                category,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: system.accentColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right_rounded,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
