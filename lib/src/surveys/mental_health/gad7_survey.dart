import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';
import 'phq_forms.dart';

/// The Generalized Anxiety Disorder-7 (GAD-7).
///
/// Seven anxiety symptoms over the last two weeks, giving a score from 0 to 21.
final class Gad7Survey extends Survey {
  /// Creates the survey.
  const Gad7Survey();

  static const _items = ['1', '2', '3', '4', '5', '6', '7'];

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'gad7',
    name: 'Generalized Anxiety Disorder-7 (GAD-7)',
    category: SurveyCategory.mentalHealth,
    minutesToComplete: 2,
    expire: Duration(days: 1),
    recallPeriod: Duration(days: 14),
    license: PhqForms.license,
    references: [
      SurveyReference(
        'Spitzer RL, Kroenke K, Williams JBW, Löwe B. A brief measure for '
        'assessing generalized anxiety disorder: the GAD-7. Archives of '
        'Internal Medicine. 2006;166(10):1092-1097.',
        doi: '10.1001/archinte.166.10.1092',
      ),
    ],
    translations: [
      SurveyTranslation.originalEnglish(source: PhqForms.translationSource),
      SurveyTranslation(
        'da',
        TranslationStatus.official,
        source: PhqForms.translationSource,
      ),
      SurveyTranslation(
        'es',
        TranslationStatus.official,
        source: PhqForms.translationSource,
      ),
      SurveyTranslation(
        'fr',
        TranslationStatus.official,
        source: PhqForms.translationSource,
      ),
    ],
    adaptations: PhqForms.adaptations,
    safetyNotice:
        'Decide before the study starts how to follow up on participants with '
        'a high score.',
  );

  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale.total(
      _items,
      bands: [
        ScoreBand('minimal', min: 0),
        ScoreBand('mild', min: 5),
        ScoreBand('moderate', min: 10),
        ScoreBand('severe', min: 15),
      ],
    ),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    for (final item in _items)
      steps.singleChoice(item, PhqForms.answers, footnote: PhqForms.stem),
  ]);
}
