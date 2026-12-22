import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';
import 'phq_forms.dart';

/// The Patient Health Questionnaire-9 (PHQ-9).
///
/// Nine depressive symptoms over the last two weeks, giving a score from 0 to
/// 27, and one question on how difficult they make daily life.
final class Phq9Survey extends Survey {
  /// Creates the survey.
  const Phq9Survey();

  /// The scale with only the item on thoughts of death or self-harm.
  ///
  /// Any score above zero needs the attention of the study team.
  static const suicidalIdeationScale = 'suicidal_ideation';

  static const _items = ['1', '2', '3', '4', '5', '6', '7', '8', '9'];

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'phq9',
    name: 'Patient Health Questionnaire-9 (PHQ-9)',
    category: SurveyCategory.mentalHealth,
    minutesToComplete: 3,
    expire: Duration(days: 1),
    recallPeriod: Duration(days: 14),
    license: PhqForms.license,
    references: [
      SurveyReference(
        'Kroenke K, Spitzer RL, Williams JBW. The PHQ-9: validity of a brief '
        'depression severity measure. Journal of General Internal Medicine. '
        '2001;16(9):606-613.',
        doi: '10.1046/j.1525-1497.2001.016009606.x',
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
        'de',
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
    adaptations: [
      ...PhqForms.adaptations,
      'Everyone gets the unscored question on difficulty. On paper it is only '
          'for people with at least one problem.',
    ],
    safetyNotice:
        'Item 9 asks about thoughts of death and self-harm. Have a plan for '
        'who sees the answers, how soon, and what they do. The app does not '
        'alert anyone by itself.',
  );

  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale.total(
      _items,
      bands: [
        ScoreBand('minimal', min: 0),
        ScoreBand('mild', min: 5),
        ScoreBand('moderate', min: 10),
        ScoreBand('moderately_severe', min: 15),
        ScoreBand('severe', min: 20),
      ],
    ),
    Scale(suicidalIdeationScale, ['9']),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    for (final item in _items)
      steps.singleChoice(item, PhqForms.answers, footnote: PhqForms.stem),
    steps.singleChoice('difficulty', [
      0,
      1,
      2,
      3,
    ], options: 'difficulty_options'),
  ]);
}
