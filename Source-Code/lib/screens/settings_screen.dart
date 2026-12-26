import 'package:flutter/material.dart';

import '../data/measurement_repository.dart';
import '../state/app_settings_store.dart';
import '../widgets/responsive_layout.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    this.onShowTour,
  });

  final VoidCallback? onShowTour;

  String _scaleLabel(double scale) {
    if (scale <= 0.92) return 'Small';
    if (scale <= 1.07) return 'Default';
    if (scale <= 1.22) return 'Large';
    return 'Extra Large';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings = AppSettingsScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: ResponsiveContentFrame(
          maxWidth: 720,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            _SectionHeading(
              icon: Icons.palette_outlined,
              label: 'Appearance',
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Theme',
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Choose warm parchment light mode, roasted-umber dark mode, or follow your device.',
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<ThemeMode>(
                        segments: const [
                          ButtonSegment(
                            value: ThemeMode.light,
                            icon: Icon(Icons.light_mode_outlined, size: 18),
                            label: Text('Light'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            icon: Icon(Icons.dark_mode_outlined, size: 18),
                            label: Text('Dark'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.system,
                            icon: Icon(Icons.settings_suggest_outlined, size: 18),
                            label: Text('Auto'),
                          ),
                        ],
                        selected: {settings.themeMode},
                        onSelectionChanged: (selection) {
                          settings.setThemeMode(selection.first);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            _SectionHeading(
              icon: Icons.text_fields_rounded,
              label: 'Text Size',
              color: theme.colorScheme.secondary,
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Reading Scale',
                          style: theme.textTheme.titleSmall,
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.secondary
                                .withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '${_scaleLabel(settings.textScale)} (${(settings.textScale * 100).round()}%)',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.secondary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Slider(
                      value: settings.textScale,
                      min: 0.85,
                      max: 1.35,
                      divisions: 10,
                      label: '${(settings.textScale * 100).round()}%',
                      onChanged: settings.setTextScale,
                    ),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _ScalePresetChip(
                          label: 'Small',
                          value: 0.9,
                          current: settings.textScale,
                          onTap: () => settings.setTextScale(0.9),
                        ),
                        _ScalePresetChip(
                          label: 'Default',
                          value: 1.0,
                          current: settings.textScale,
                          onTap: () => settings.setTextScale(1.0),
                        ),
                        _ScalePresetChip(
                          label: 'Large',
                          value: 1.15,
                          current: settings.textScale,
                          onTap: () => settings.setTextScale(1.15),
                        ),
                        _ScalePresetChip(
                          label: 'XL',
                          value: 1.3,
                          current: settings.textScale,
                          onTap: () => settings.setTextScale(1.3),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        'Preview: 1 Hasta (≈ 45.7 cm) spans from the elbow to the middle fingertip.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            _SectionHeading(
              icon: Icons.accessibility_new_rounded,
              label: 'Accessibility',
              color: theme.colorScheme.tertiary,
            ),
            const SizedBox(height: 10),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('High Contrast'),
                    subtitle: const Text(
                      'Increase color contrast for labels, outlines, and badges.',
                    ),
                    value: settings.highContrast,
                    onChanged: settings.setHighContrast,
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Reduce Motion'),
                    subtitle: const Text(
                      'Minimize screen transitions and animated effects.',
                    ),
                    value: settings.reduceMotion,
                    onChanged: settings.setReduceMotion,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            _SectionHeading(
              icon: Icons.storage_outlined,
              label: 'Data Source',
              color: theme.colorScheme.secondary,
            ),
            const SizedBox(height: 10),
            _SampleDataStatusCard(),
            const SizedBox(height: 22),
            if (onShowTour != null) ...[
              Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  leading: Icon(
                    Icons.help_outline_rounded,
                    color: theme.colorScheme.primary,
                  ),
                  title: const Text('Replay App Tour'),
                  subtitle: const Text('Revisit the 3-step introduction.'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    Navigator.of(context).pop();
                    onShowTour!();
                  },
                ),
              ),
              const SizedBox(height: 12),
            ],
            OutlinedButton.icon(
              onPressed: () {
                settings.resetDefaults();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Settings reset to defaults.'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              icon: const Icon(Icons.restart_alt_rounded, size: 18),
              label: const Text('Reset to Defaults'),
            ),
          ],
          ),
        ),
      ),
    );
  }
}

class _SampleDataStatusCard extends StatelessWidget {
  const _SampleDataStatusCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const repo = SampleMeasurementRepository.instance;
    final systems = repo.getSystems();
    final totalUnits = systems.fold<int>(
      0,
      (sum, system) => sum + system.units.length,
    );
    final glossaryCount = repo.getGlossaryTerms().length;
    final quizCount = repo.getQuizQuestions().length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  repo.sourceLabel,
                  style: theme.textTheme.titleSmall,
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    repo.isSampleData ? 'Demo Mode' : 'Live',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.secondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Loaded via MeasurementRepository so you can explore every screen offline now and connect a live backend later.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            Text(
              '${systems.length} systems • $totalUnits units • $glossaryCount glossary terms • $quizCount quiz questions',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Text(
          label.toUpperCase(),
          style: theme.textTheme.labelMedium?.copyWith(
            color: color,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.9,
          ),
        ),
      ],
    );
  }
}

class _ScalePresetChip extends StatelessWidget {
  const _ScalePresetChip({
    required this.label,
    required this.value,
    required this.current,
    required this.onTap,
  });

  final String label;
  final double value;
  final double current;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isSelected = (current - value).abs() < 0.03;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(),
    );
  }
}
