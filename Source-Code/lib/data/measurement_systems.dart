import 'package:flutter/material.dart';

import '../models/measurement_system.dart';

const List<String> kMeasurementCategories = [
  'All',
  'Length',
  'Weight',
  'Volume',
  'Area',
  'Navigation',
];

const List<UnitSpotlight> kUnitSpotlights = [
  UnitSpotlight(
    unitName: '1 Hasta',
    systemName: 'Ancient Indian System',
    equivalent: '≈ 45.7 cm (18 in)',
    story:
        'Measured from the tip of the elbow to the middle fingertip, used in temple craft, textiles, and daily trade.',
  ),
  UnitSpotlight(
    unitName: '1 Royal Cubit',
    systemName: 'Ancient Egyptian System',
    equivalent: '≈ 52.4 cm',
    story:
        'Standardized in granite rods and subdivided into 7 palms of 4 digits each to align monumental stonework.',
  ),
  UnitSpotlight(
    unitName: '1 Shaku',
    systemName: 'Japanese Shaku-Kanhō',
    equivalent: '≈ 30.3 cm',
    story:
        'Still echoed in traditional carpentry, tatami proportions, and the spacing of wooden joinery.',
  ),
  UnitSpotlight(
    unitName: '1 Fathom',
    systemName: 'Traditional Maritime',
    equivalent: '1.83 m (6 ft)',
    story:
        'Defined by a sailor’s outstretched arms when hauling sounding lines to gauge water depth.',
  ),
];

const List<MeasurementSystem> kMeasurementSystems = [
  MeasurementSystem(
    id: 'indian',
    name: 'Ancient Indian (Hasta & Yojana)',
    region: 'South Asia',
    era: 'c. 1500 BCE – Present',
    summary:
        'Human-proportioned units rooted in architecture, astronomy, weaving, and regional grain markets.',
    categories: ['Length', 'Weight', 'Volume'],
    accentColor: Color(0xFFB4532A),
    icon: Icons.temple_hindu_outlined,
    units: [
      MeasurementUnit(
        name: 'Angula',
        category: 'Length',
        metricEquivalent: '≈ 1.9 cm',
        originNote: 'Width of a single finger joint.',
      ),
      MeasurementUnit(
        name: 'Hasta',
        category: 'Length',
        metricEquivalent: '≈ 45.7 cm',
        originNote: 'Elbow to middle fingertip (24 angulas).',
      ),
      MeasurementUnit(
        name: 'Ratti',
        category: 'Weight',
        metricEquivalent: '≈ 0.12 g',
        originNote: 'Based on the remarkably uniform Abrus precatorius seed.',
      ),
      MeasurementUnit(
        name: 'Seer',
        category: 'Volume',
        metricEquivalent: '≈ 0.93 kg / L',
        originNote: 'Widely used for grain and dry goods across South Asia.',
      ),
    ],
  ),
  MeasurementSystem(
    id: 'japanese',
    name: 'Japanese Shaku-Kanhō',
    region: 'East Asia',
    era: 'c. 700 CE – Modern Craft',
    summary:
        'An elegant decimal system of length, volume, and area that shaped tatami rooms and timber joinery.',
    categories: ['Length', 'Area', 'Volume'],
    accentColor: Color(0xFF1F6E6C),
    icon: Icons.architecture_outlined,
    units: [
      MeasurementUnit(
        name: 'Sun',
        category: 'Length',
        metricEquivalent: '≈ 3.03 cm',
        originNote: 'One-tenth of a shaku, common in tailoring and crafts.',
      ),
      MeasurementUnit(
        name: 'Shaku',
        category: 'Length',
        metricEquivalent: '≈ 30.3 cm',
        originNote: 'Traditional carpenter’s primary measure.',
      ),
      MeasurementUnit(
        name: 'Tsubo',
        category: 'Area',
        metricEquivalent: '≈ 3.31 m²',
        originNote: 'Area of two standard tatami mats placed side by side.',
      ),
      MeasurementUnit(
        name: 'Gō',
        category: 'Volume',
        metricEquivalent: '≈ 180.4 mL',
        originNote: 'Still the everyday serving cup for rice and sake.',
      ),
    ],
  ),
  MeasurementSystem(
    id: 'egyptian',
    name: 'Ancient Egyptian Cubit',
    region: 'North Africa',
    era: 'c. 2700 BCE – 300 BCE',
    summary:
        'Precision surveying and architectural measures carved directly onto master stone and wood cubit rods.',
    categories: ['Length', 'Area', 'Volume'],
    accentColor: Color(0xFFC8963E),
    icon: Icons.account_balance_outlined,
    units: [
      MeasurementUnit(
        name: 'Digit',
        category: 'Length',
        metricEquivalent: '≈ 1.87 cm',
        originNote: 'Smallest everyday subdivision of a cubit rod.',
      ),
      MeasurementUnit(
        name: 'Palm',
        category: 'Length',
        metricEquivalent: '≈ 7.48 cm',
        originNote: 'Four digits wide; seven palms form one royal cubit.',
      ),
      MeasurementUnit(
        name: 'Royal Cubit',
        category: 'Length',
        metricEquivalent: '≈ 52.4 cm',
        originNote: 'Used to lay out temples, canals, and pyramids.',
      ),
    ],
  ),
  MeasurementSystem(
    id: 'roman',
    name: 'Roman Mensura',
    region: 'Mediterranean',
    era: 'c. 500 BCE – 500 CE',
    summary:
        'Standardized civic and engineering units that kept roads, aqueducts, and markets aligned across an empire.',
    categories: ['Length', 'Weight', 'Volume'],
    accentColor: Color(0xFF7A4435),
    icon: Icons.route_outlined,
    units: [
      MeasurementUnit(
        name: 'Pes (Foot)',
        category: 'Length',
        metricEquivalent: '≈ 29.6 cm',
        originNote: 'Base unit divided into 12 unciae (inches) or 16 digiti.',
      ),
      MeasurementUnit(
        name: 'Mille Passus',
        category: 'Length',
        metricEquivalent: '≈ 1.48 km',
        originNote: 'One thousand double paces — origin of the modern mile.',
      ),
      MeasurementUnit(
        name: 'Libra',
        category: 'Weight',
        metricEquivalent: '≈ 328.9 g',
        originNote: 'Source of the abbreviation "lb" for pound.',
      ),
    ],
  ),
  MeasurementSystem(
    id: 'imperial',
    name: 'British Customary & Imperial',
    region: 'Europe & Atlantic',
    era: 'c. 1200 CE – Present',
    summary:
        'A rich tapestry of medieval trade measures formalized into unified yards, stones, and gallons.',
    categories: ['Length', 'Weight', 'Volume', 'Area'],
    accentColor: Color(0xFF3A5A78),
    icon: Icons.balance_outlined,
    units: [
      MeasurementUnit(
        name: 'Chain',
        category: 'Length',
        metricEquivalent: '20.12 m',
        originNote: 'Gunter’s surveyor chain — also the length of a cricket pitch.',
      ),
      MeasurementUnit(
        name: 'Stone',
        category: 'Weight',
        metricEquivalent: '6.35 kg',
        originNote: 'Equivalent to 14 pounds, still used in everyday speech.',
      ),
      MeasurementUnit(
        name: 'Acre',
        category: 'Area',
        metricEquivalent: '≈ 4,047 m²',
        originNote: 'Traditionally the land one yoke of oxen plowed in a day.',
      ),
    ],
  ),
  MeasurementSystem(
    id: 'maritime',
    name: 'Traditional Maritime',
    region: 'Global Seas',
    era: 'c. 1400 CE – Present',
    summary:
        'Charting, sounding, and speed units tailored for navigating open oceans by lead line and log.',
    categories: ['Navigation', 'Length'],
    accentColor: Color(0xFF235B6E),
    icon: Icons.explore_outlined,
    units: [
      MeasurementUnit(
        name: 'Fathom',
        category: 'Navigation',
        metricEquivalent: '1.83 m',
        originNote: 'Arm-span measure for sounding coastal waters.',
      ),
      MeasurementUnit(
        name: 'Cable',
        category: 'Navigation',
        metricEquivalent: '≈ 185.2 m',
        originNote: 'One-tenth of a nautical mile.',
      ),
      MeasurementUnit(
        name: 'Nautical Mile',
        category: 'Navigation',
        metricEquivalent: '1.852 km',
        originNote: 'Tied directly to one minute of latitude on Earth.',
      ),
    ],
  ),
];
