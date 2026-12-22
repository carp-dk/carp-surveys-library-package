import 'package:research_package/research_package.dart';

import '../../model/model.dart';

/// A two-question sleep diary, to be asked every morning.
final class DailySleepSurvey extends Survey {
  /// Creates the survey.
  const DailySleepSurvey();

  static const _translationSource = 'Used in a CARP study.';

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'daily_sleep',
    name: 'Daily sleep',
    category: SurveyCategory.sleep,
    sharedCategories: {SurveyCategory.lifestyle},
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

  /// The values are the ones earlier CARP studies use, so data can be combined.
  /// That is why the duration goes from 3 (short) to 1 (long).
  @override
  RPOrderedTask createTask() => steps.task([
    steps.singleChoice('quality', [0, 1, 2, 3, 4], options: 'quality_options'),
    steps.singleChoice('duration', [3, 2, 1], options: 'duration_options'),
  ]);
}
