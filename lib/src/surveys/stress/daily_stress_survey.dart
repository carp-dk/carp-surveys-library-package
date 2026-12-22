import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../steps/survey_step_builder.dart';

/// A single stress rating from 0 to 10, to be asked every day.
final class DailyStressSurvey extends Survey {
  /// Creates the survey.
  const DailyStressSurvey();

  static const _translationSource = 'Used in a CARP study.';

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'daily_stress',
    name: 'Daily stress',
    category: SurveyCategory.stress,
    sharedCategories: {SurveyCategory.mentalHealth},
    minutesToComplete: 1,
    expire: Duration(hours: 23),
    recallPeriod: Duration(days: 1),
    license: SurveyLicense.carp,
    references: [
      SurveyReference(
        'Copenhagen Research Platform (CARP), Technical University of Denmark. '
        'Not a validated instrument.',
        url: 'https://carp.dk',
      ),
    ],
    translations: [
      SurveyTranslation.originalEnglish(),
      SurveyTranslation(
        'da',
        TranslationStatus.community,
        source: _translationSource,
      ),
      SurveyTranslation(
        'de',
        TranslationStatus.community,
        source: _translationSource,
      ),
      SurveyTranslation(
        'es',
        TranslationStatus.community,
        source: _translationSource,
      ),
    ],
  );

  @override
  RPOrderedTask createTask() => steps.task([
    steps.question(
      'level',
      RPSliderAnswerFormat(minValue: 0, maxValue: 10, divisions: 10),
      footnote: SurveyStepBuilder.sliderHint,
    ),
  ]);
}
