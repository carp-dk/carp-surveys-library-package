import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';

/// The CDC Healthy Days Core Module (HRQOL-4).
///
/// General health, and the number of days in the past 30 days with poor
/// physical health, poor mental health and limited activity.
final class Hrqol4Survey extends Survey {
  /// Creates the survey.
  const Hrqol4Survey();

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'hrqol4',
    name: 'CDC Healthy Days Core Module (HRQOL-4)',
    category: SurveyCategory.wellbeing,
    sharedCategories: {SurveyCategory.physicalHealth},
    minutesToComplete: 2,
    expire: Duration(days: 7),
    recallPeriod: Duration(days: 30),
    license: SurveyLicense(
      name: 'Public domain (work of the US government)',
      attribution: 'Centers for Disease Control and Prevention (CDC)',
      commercialUse: CommercialUse.allowed,
      url: 'https://stacks.cdc.gov/view/cdc/6406',
    ),
    references: [
      SurveyReference(
        'Centers for Disease Control and Prevention. Measuring Healthy Days: '
        'Population Assessment of Health-Related Quality of Life. Atlanta, '
        'Georgia: CDC; 2000.',
        url: 'https://stacks.cdc.gov/view/cdc/6406',
      ),
      SurveyReference(
        'Moriarty DG, Zack MM, Kobau R. The Centers for Disease Control and '
        "Prevention's Healthy Days Measures - Population tracking of perceived "
        'physical and mental health over time. Health and Quality of Life '
        'Outcomes. 2003;1:37.',
        doi: '10.1186/1477-7525-1-37',
      ),
    ],
    adaptations: [
      'Every participant gets question 4. In the interview it is skipped when '
          'questions 2 and 3 are both zero.',
      'The answers "Don\'t know" and "Refused" are left out.',
    ],
  );

  @override
  SurveyScorer get scorer => const Hrqol4Scorer();

  @override
  RPOrderedTask createTask() => steps.task([
    steps.singleChoice('general_health', [1, 2, 3, 4, 5]),
    for (final item in ['physical_days', 'mental_days', 'limited_days'])
      steps.question(
        item,
        RPIntegerAnswerFormat(
          minValue: 0,
          maxValue: 30,
          suffix: textKey('units.days'),
        ),
      ),
  ]);
}

/// Scores the HRQOL-4.
///
/// The total is the number of unhealthy days: the days with poor physical
/// health plus the days with poor mental health, with a maximum of 30.
final class Hrqol4Scorer implements SurveyScorer {
  /// Creates the scorer.
  const Hrqol4Scorer();

  static const _maxDays = 30;

  static const _days = ScaleScorer([
    Scale('general_health', ['general_health']),
    Scale('physical_days', ['physical_days']),
    Scale('mental_days', ['mental_days']),
    Scale('limited_days', ['limited_days']),
  ]);

  @override
  Set<String> get scaleIds => {SurveyScore.totalScale, ..._days.scaleIds};

  @override
  SurveyScore score(SurveyAnswers answers) {
    final physical = answers['physical_days'];
    final mental = answers['mental_days'];
    return SurveyScore(answers.surveyId, {
      if (physical != null && mental != null)
        SurveyScore.totalScale: ScaleScore(
          (physical + mental).clamp(0, _maxDays),
        ),
      ..._days.score(answers).scales,
    });
  }
}
