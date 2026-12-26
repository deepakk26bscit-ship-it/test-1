import 'package:flutter/material.dart';

class MeasurementUnit {
  const MeasurementUnit({
    required this.name,
    required this.category,
    required this.metricEquivalent,
    required this.modernComparison,
    required this.originNote,
    required this.meaning,
    required this.history,
    required this.culturalContext,
    required this.usageExamples,
  });

  final String name;
  final String category;
  final String metricEquivalent;
  final String modernComparison;
  final String originNote;
  final String meaning;
  final String history;
  final String culturalContext;
  final List<String> usageExamples;
}

class MeasurementSystem {
  const MeasurementSystem({
    required this.id,
    required this.name,
    required this.region,
    required this.era,
    required this.period,
    required this.summary,
    required this.categories,
    required this.accentColor,
    required this.icon,
    required this.units,
  });

  final String id;
  final String name;
  final String region;
  final String era;
  final String period;
  final String summary;
  final List<String> categories;
  final Color accentColor;
  final IconData icon;
  final List<MeasurementUnit> units;
}

class UnitSpotlight {
  const UnitSpotlight({
    required this.unitName,
    required this.systemId,
    required this.systemName,
    required this.targetUnitName,
    required this.equivalent,
    required this.story,
  });

  final String unitName;
  final String systemId;
  final String systemName;
  final String targetUnitName;
  final String equivalent;
  final String story;
}
