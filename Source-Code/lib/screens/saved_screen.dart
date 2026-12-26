import 'package:flutter/material.dart';

import '../data/measurement_systems.dart';
import '../models/measurement_system.dart';
import '../state/saved_measurements_store.dart';
import 'measurement_detail_screen.dart';

class _SavedEntry {
  const _SavedEntry({required this.system, required this.unit});

  final MeasurementSystem system;
  final MeasurementUnit unit;
}

class SavedScreen extends StatelessWidget {
  const SavedScreen({
    super.key,
    required this.onBrowseTap,
  });

  final VoidCallback onBrowseTap;

  List<_SavedEntry> _resolveSaved(SavedMeasurementsStore store) {
    final entries = <_SavedEntry>[];
    for (final system in kMeasurementSystems) {
      for (final unit in system.units) {
        if (store.isSaved(system, unit)) {
          entries.add(_SavedEntry(system: system, unit: unit));
        }
      }
    }
    return entries;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final store = SavedMeasurementsScope.of(context);
    final entries = _resolveSaved(store);

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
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
                      onPressed: onBrowseTap,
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
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 28),
            sliver: SliverList.separated(
              itemCount: entries.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final entry = entries[index];
                return Card(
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
                            onPressed: () {
                              store.remove(entry.system, entry.unit);
                            },
                          ),
                        ],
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
