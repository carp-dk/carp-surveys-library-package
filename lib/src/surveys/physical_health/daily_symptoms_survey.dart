import 'package:research_package/research_package.dart';

import '../../model/model.dart';

/// A one-question diary of common symptoms of infection and illness.
final class DailySymptomsSurvey extends Survey {
  /// Creates the survey.
  const DailySymptomsSurvey();

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'daily_symptoms',
    name: 'Daily symptoms',
    category: SurveyCategory.physicalHealth,
    minutesToComplete: 1,
    expire: Duration(days: 1),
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
      SurveyTranslation('da', TranslationStatus.draft),
    ],
  );

  @override
  RPOrderedTask createTask() => steps.task([
    steps.multipleChoice('symptoms', [
      for (var symptom = 1; symptom <= 13; symptom++) symptom,
    ]),
  ]);
}
