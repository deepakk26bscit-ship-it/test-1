import '../models/measurement_system.dart';
import 'glossary_terms.dart';
import 'measurement_systems.dart';
import 'quiz_questions.dart';

/// Abstraction separating Measora's UI from where measurement data comes from.
/// Swap [SampleMeasurementRepository] with an API or local database
/// implementation once a live data source is connected.
abstract class MeasurementRepository {
  bool get isSampleData;
  String get sourceLabel;

  List<MeasurementSystem> getSystems();
  List<UnitSpotlight> getSpotlights();
  List<GlossaryTerm> getGlossaryTerms();
  List<QuizQuestion> getQuizQuestions();
}

/// Offline repository populated with curated sample measurement data so the
/// entire app can be explored immediately before connecting a backend source.
class SampleMeasurementRepository implements MeasurementRepository {
  const SampleMeasurementRepository();

  static const SampleMeasurementRepository instance =
      SampleMeasurementRepository();

  @override
  bool get isSampleData => true;

  @override
  String get sourceLabel => 'Offline Sample Dataset';

  @override
  List<MeasurementSystem> getSystems() => kMeasurementSystems;

  @override
  List<UnitSpotlight> getSpotlights() => kUnitSpotlights;

  @override
  List<GlossaryTerm> getGlossaryTerms() => kGlossaryTerms;

  @override
  List<QuizQuestion> getQuizQuestions() => kQuizQuestions;
}
