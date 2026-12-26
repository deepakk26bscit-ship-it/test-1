import 'package:flutter/material.dart';

import '../models/measurement_system.dart';

/// Reactive store tracking explored measurement topics and completed quizzes.
class LearningProgressStore extends ChangeNotifier {
  final Set<String> _exploredKeys = {};
  int _quizzesCompleted = 0;
  int _bestQuizPercent = 0;

  static String keyFor(MeasurementSystem system, MeasurementUnit unit) {
    return '${system.id}:${unit.name}';
  }

  int get exploredCount => _exploredKeys.length;
  int get quizzesCompleted => _quizzesCompleted;
  int get bestQuizPercent => _bestQuizPercent;

  bool isExplored(MeasurementSystem system, MeasurementUnit unit) {
    return _exploredKeys.contains(keyFor(system, unit));
  }

  void markExplored(MeasurementSystem system, MeasurementUnit unit) {
    if (_exploredKeys.add(keyFor(system, unit))) {
      notifyListeners();
    }
  }

  void recordQuizResult({required int score, required int total}) {
    if (total <= 0) return;
    _quizzesCompleted++;
    final percent = (score / total * 100).round();
    if (percent > _bestQuizPercent) {
      _bestQuizPercent = percent;
    }
    notifyListeners();
  }
}

/// Provides [LearningProgressStore] reactively across the widget tree.
class LearningProgressScope extends InheritedNotifier<LearningProgressStore> {
  const LearningProgressScope({
    super.key,
    required LearningProgressStore store,
    required super.child,
  }) : super(notifier: store);

  static LearningProgressStore of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<LearningProgressScope>();
    assert(scope != null, 'LearningProgressScope not found in context');
    return scope!.notifier!;
  }
}
