import 'package:flutter/material.dart';

import '../models/measurement_system.dart';

/// Reactive store managing the learner's personal saved collection.
class SavedMeasurementsStore extends ChangeNotifier {
  final Set<String> _savedKeys = {};

  static String keyFor(MeasurementSystem system, MeasurementUnit unit) {
    return '${system.id}:${unit.name}';
  }

  int get count => _savedKeys.length;

  bool isSaved(MeasurementSystem system, MeasurementUnit unit) {
    return _savedKeys.contains(keyFor(system, unit));
  }

  bool isKeySaved(String key) => _savedKeys.contains(key);

  List<String> get savedKeys => List.unmodifiable(_savedKeys);

  /// Returns `true` if the unit is now saved, or `false` if removed.
  bool toggle(MeasurementSystem system, MeasurementUnit unit) {
    final key = keyFor(system, unit);
    final added = _savedKeys.add(key);
    if (!added) {
      _savedKeys.remove(key);
    }
    notifyListeners();
    return added;
  }

  void remove(MeasurementSystem system, MeasurementUnit unit) {
    if (_savedKeys.remove(keyFor(system, unit))) {
      notifyListeners();
    }
  }

  void restore(MeasurementSystem system, MeasurementUnit unit) {
    if (_savedKeys.add(keyFor(system, unit))) {
      notifyListeners();
    }
  }

  void clearAll() {
    if (_savedKeys.isNotEmpty) {
      _savedKeys.clear();
      notifyListeners();
    }
  }
}

/// Provides [SavedMeasurementsStore] reactively across the widget tree.
class SavedMeasurementsScope extends InheritedNotifier<SavedMeasurementsStore> {
  const SavedMeasurementsScope({
    super.key,
    required SavedMeasurementsStore store,
    required super.child,
  }) : super(notifier: store);

  static SavedMeasurementsStore of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<SavedMeasurementsScope>();
    assert(scope != null, 'SavedMeasurementsScope not found in context');
    return scope!.notifier!;
  }
}
