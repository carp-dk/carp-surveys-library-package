import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';
import 'phq_forms.dart';

/// The Patient Health Questionnaire-4 (PHQ-4).
///
/// An ultra-brief screener with two items on anxiety and two on depression,
/// giving a score from 0 to 12.
final class Phq4Survey extends Survey {
  /// Creates the survey.
  const Phq4Survey();

  static const _translationSource =
      'Put together from the PHQ-9 and GAD-7 forms on phqscreeners.com, which '
      'have the same items.';

  static const _screenBands = [
    ScoreBand('negative', min: 0),
    ScoreBand('positive', min: 3),
  ];

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'phq4',
    name: 'Patient Health Questionnaire-4 (PHQ-4)',
    category: SurveyCategory.mentalHealth,
    minutesToComplete: 1,
    expire: Duration(days: 1),
    recallPeriod: Duration(days: 14),
    license: PhqForms.license,
    references: [
      SurveyReference(
        'Kroenke K, Spitzer RL, Williams JBW, Löwe B. An ultra-brief screening '
        'scale for anxiety and depression: the PHQ-4. Psychosomatics. '
        '2009;50(6):613-621.',
        doi: '10.1016/S0033-3182(09)70864-3',
      ),
    ],
    translations: [
      SurveyTranslation.originalEnglish(source: PhqForms.translationSource),
      SurveyTranslation(
        'da',
        TranslationStatus.official,
        source: _translationSource,
      ),
      SurveyTranslation(
        'es',
        TranslationStatus.official,
        source: _translationSource,
      ),
      SurveyTranslation(
        'fr',
        TranslationStatus.official,
        source: _translationSource,
      ),
    ],
    adaptations: PhqForms.adaptations,
    safetyNotice:
        'This is a screener. Decide before the study starts how to follow up '
        'on participants who screen positive.',
  );

  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale.total(
      ['1', '2', '3', '4'],
      bands: [
        ScoreBand('normal', min: 0),
        ScoreBand('mild', min: 3),
        ScoreBand('moderate', min: 6),
        ScoreBand('severe', min: 9),
      ],
    ),
    Scale('anxiety', ['1', '2'], bands: _screenBands),
    Scale('depression', ['3', '4'], bands: _screenBands),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    for (final item in ['1', '2', '3', '4'])
      steps.singleChoice(item, PhqForms.answers, footnote: PhqForms.stem),
  ]);
}
