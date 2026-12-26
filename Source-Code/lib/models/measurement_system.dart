import 'package:flutter/material.dart';

class MeasurementUnit {
  const MeasurementUnit({
    required this.name,
    required this.category,
    required this.metricEquivalent,
    required this.originNote,
  });

  final String name;
  final String category;
  final String metricEquivalent;
  final String originNote;
}

class MeasurementSystem {
  const MeasurementSystem({
    required this.id,
    required this.name,
    required this.region,
    required this.era,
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
  final String summary;
  final List<String> categories;
  final Color accentColor;
  final IconData icon;
  final List<MeasurementUnit> units;
}

class UnitSpotlight {
  const UnitSpotlight({
    required this.unitName,
    required this.systemName,
    required this.equivalent,
    required this.story,
  });

  final String unitName;
  final String systemName;
  final String equivalent;
  final String story;
}
