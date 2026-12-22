import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';
import 'ipaq_sf_scorer.dart';

/// The International Physical Activity Questionnaire, short form (IPAQ-SF).
///
/// Days and time spent on vigorous and moderate activity, walking and sitting
/// in the last 7 days.
final class IpaqSfSurvey extends Survey {
  /// Creates the survey.
  const IpaqSfSurvey();

  static const _maxHoursPerDay = 16;
  static const _maxMinutes = 59;

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'ipaq_sf',
    name: 'International Physical Activity Questionnaire, short form (IPAQ-SF)',
    category: SurveyCategory.lifestyle,
    sharedCategories: {SurveyCategory.physicalHealth},
    minutesToComplete: 4,
    expire: Duration(days: 3),
    recallPeriod: Duration(days: 7),
    license: SurveyLicense(
      name: 'Open access, no permission required',
      attribution: 'IPAQ Research Committee',
      url: 'https://sites.google.com/view/ipaq',
    ),
    references: [
      SurveyReference(
        'Craig CL, Marshall AL, Sjöström M, Bauman AE, Booth ML, Ainsworth BE, '
        'et al. International Physical Activity Questionnaire: 12-country '
        'reliability and validity. Medicine and Science in Sports and '
        'Exercise. 2003;35(8):1381-1395.',
        doi: '10.1249/01.MSS.0000078924.61453.FB',
      ),
      SurveyReference(
        'IPAQ Research Committee. Guidelines for Data Processing and Analysis '
        'of the International Physical Activity Questionnaire (IPAQ) - Short '
        'and Long Forms. 2005.',
        url: 'https://sites.google.com/view/ipaq/score',
      ),
    ],
    translations: [
      SurveyTranslation.originalEnglish(
        source: 'The British self-administered form of August 2002.',
      ),
    ],
    adaptations: [
      'The number of days is chosen from a list. Zero days skips the question '
          'on time, like "No vigorous physical activities" does on paper.',
      'The definition of each activity is on a page of its own, before the '
          'question.',
      'Skipping a question on time replaces "Don\'t know/Not sure".',
      'At most 16 hours a day can be entered, the most the scoring rules '
          'accept.',
    ],
  );

  @override
  SurveyScorer get scorer => const IpaqSfScorer();

  @override
  RPOrderedTask createTask() => steps.branchingTask(
    [
      steps.explanation('vigorous'),
      _days('vigorous_days'),
      _time('vigorous'),
      steps.explanation('moderate'),
      _days('moderate_days'),
      _time('moderate'),
      steps.explanation('walking'),
      _days('walking_days'),
      _time('walking'),
      steps.explanation('sitting'),
      _time('sitting'),
    ],
    jumps: {
      'vigorous_days': {0: 'moderate'},
      'moderate_days': {0: 'walking'},
      'walking_days': {0: 'sitting'},
    },
  );

  RPQuestionStep _days(String item) => steps.singleChoice(item, [
    0,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
  ], options: 'days_options');

  /// Hours and minutes on one page. Leaving one empty means zero.
  RPFormStep _time(String activity) => RPFormStep(
    identifier: stepId('${activity}_time'),
    title: textKey('items.${activity}_time'),
    optional: true,
    footnote: textKey('time_hint'),
    questions: [
      _number('${activity}_hours', 'hours', _maxHoursPerDay),
      _number('${activity}_minutes', 'minutes', _maxMinutes),
    ],
  );

  RPQuestionStep _number(String item, String unit, int max) => RPQuestionStep(
    identifier: stepId(item),
    title: textKey('units.$unit'),
    optional: true,
    answerFormat: RPIntegerAnswerFormat(minValue: 0, maxValue: max),
  );
}
