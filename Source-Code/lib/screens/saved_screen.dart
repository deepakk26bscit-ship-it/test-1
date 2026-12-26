import 'package:flutter/material.dart';

import '../data/measurement_systems.dart';
import '../models/measurement_system.dart';
import '../state/saved_measurements_store.dart';
import 'measurement_detail_screen.dart';

enum _SavedSort {
  recent('Recent'),
  name('A–Z'),
  category('Category'),
  region('Region');

  const _SavedSort(this.label);
  final String label;
}

class _SavedEntry {
  const _SavedEntry({
    required this.system,
    required this.unit,
    required this.savedOrder,
  });

  final MeasurementSystem system;
  final MeasurementUnit unit;
  final int savedOrder;
}

class SavedScreen extends StatefulWidget {
  const SavedScreen({
    super.key,
    required this.onBrowseTap,
  });

  final VoidCallback onBrowseTap;

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  _SavedSort _sort = _SavedSort.recent;

  List<_SavedEntry> _resolveSaved(SavedMeasurementsStore store) {
    final keys = store.savedKeys;
    final entries = <_SavedEntry>[];
    for (final system in kMeasurementSystems) {
      for (final unit in system.units) {
        final key = SavedMeasurementsStore.keyFor(system, unit);
        final order = keys.indexOf(key);
        if (order != -1) {
          entries.add(
            _SavedEntry(system: system, unit: unit, savedOrder: order),
          );
        }
      }
    }

    switch (_sort) {
      case _SavedSort.recent:
        entries.sort((a, b) => b.savedOrder.compareTo(a.savedOrder));
      case _SavedSort.name:
        entries.sort((a, b) => a.unit.name.compareTo(b.unit.name));
      case _SavedSort.category:
        entries.sort((a, b) {
          final byCategory = a.unit.category.compareTo(b.unit.category);
          return byCategory != 0
              ? byCategory
              : a.unit.name.compareTo(b.unit.name);
        });
      case _SavedSort.region:
        entries.sort((a, b) {
          final byRegion = a.system.region.compareTo(b.system.region);
          return byRegion != 0
              ? byRegion
              : a.unit.name.compareTo(b.unit.name);
        });
    }

    return entries;
  }

  void _removeEntry(
    BuildContext context,
    SavedMeasurementsStore store,
    _SavedEntry entry,
  ) {
    store.remove(entry.system, entry.unit);
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text('Removed ${entry.unit.name} from saved items.'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => store.restore(entry.system, entry.unit),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final store = SavedMeasurementsScope.of(context);
    final entries = _resolveSaved(store);

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
          sliver: SliverToBoxAdapter(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Saved Collection',
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        entries.isEmpty
                            ? 'Bookmark traditional measurements to revisit them anytime.'
                            : '${entries.length} ${entries.length == 1 ? 'measurement' : 'measurements'} saved',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (entries.isNotEmpty)
                  TextButton(
                    onPressed: () {
                      store.clearAll();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Cleared saved collection.'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    child: const Text('Clear all'),
                  ),
              ],
            ),
          ),
        ),
        if (entries.isNotEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _SavedSort.values.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final option = _SavedSort.values[index];
                    final selected = _sort == option;
                    return ChoiceChip(
                      avatar: selected
                          ? null
                          : Icon(
                              Icons.sort_rounded,
                              size: 15,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                      label: Text(option.label),
                      selected: selected,
                      onSelected: (_) => setState(() => _sort = option),
                    );
                  },
                ),
              ),
            ),
          ),
        if (entries.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color:
                            theme.colorScheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Icon(
                        Icons.bookmark_border_rounded,
                        size: 34,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Your collection is empty',
                      style: theme.textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tap the bookmark icon on any measurement detail page or in Browse to keep it here.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: widget.onBrowseTap,
                      icon: const Icon(Icons.grid_view_rounded, size: 18),
                      label: const Text('Browse Measurements'),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
            sliver: SliverList.separated(
              itemCount: entries.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final entry = entries[index];
                final key =
                    SavedMeasurementsStore.keyFor(entry.system, entry.unit);
                return Dismissible(
                  key: ValueKey(key),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Icon(
                      Icons.bookmark_remove_outlined,
                      color: theme.colorScheme.onErrorContainer,
                    ),
                  ),
                  onDismissed: (_) => _removeEntry(context, store, entry),
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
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
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: entry.system.accentColor
                                    .withValues(alpha: 0.13),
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
                                    '${entry.system.region} • ${entry.unit.category} • ${entry.unit.metricEquivalent}',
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
                            IconButton(
                              tooltip: 'Remove from collection',
                              icon: Icon(
                                Icons.bookmark_rounded,
                                color: theme.colorScheme.primary,
                              ),
                              onPressed: () =>
                                  _removeEntry(context, store, entry),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
