import 'package:research_package/research_package.dart';

import '../../model/model.dart';

/// Sex, age group and smoking habits.
final class DemographicsSurvey extends Survey {
  /// Creates the survey.
  const DemographicsSurvey();

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'demographics',
    name: 'Demographics',
    category: SurveyCategory.background,
    sharedCategories: {SurveyCategory.lifestyle},
    minutesToComplete: 1,
    expire: Duration(days: 5),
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
        source: 'Used in a CARP study. Leftover English words are translated.',
      ),
    ],
  );

  @override
  RPOrderedTask createTask() => steps.task([
    steps.singleChoice('sex', _oneTo(4), options: 'sex_options'),
    steps.singleChoice('age_group', _oneTo(10), options: 'age_group_options'),
    steps.singleChoice('smoking', _oneTo(7), options: 'smoking_options'),
  ]);

  static List<int> _oneTo(int last) => [for (var i = 1; i <= last; i++) i];
}
