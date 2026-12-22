import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';

/// The Alcohol Use Disorders Identification Test (AUDIT), self-report version.
///
/// Ten questions about alcohol, giving a score from 0 to 40. The first three
/// questions are the AUDIT-C, which gets its own score.
final class AuditSurvey extends Survey {
  /// Creates the survey.
  const AuditSurvey();

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'audit',
    name: 'Alcohol Use Disorders Identification Test (AUDIT)',
    category: SurveyCategory.lifestyle,
    sharedCategories: {SurveyCategory.mentalHealth},
    minutesToComplete: 3,
    expire: Duration(days: 7),
    recallPeriod: Duration(days: 365),
    license: SurveyLicense(
      name: 'Free to reproduce and translate for non-commercial purposes',
      attribution:
          'World Health Organization, Department of Mental Health and '
          'Substance Dependence',
      commercialUse: CommercialUse.prohibited,
      url: 'https://www.who.int/publications/i/item/WHO-MSD-MSB-01.6a',
    ),
    references: [
      SurveyReference(
        'Babor TF, Higgins-Biddle JC, Saunders JB, Monteiro MG. AUDIT: The '
        'Alcohol Use Disorders Identification Test: Guidelines for use in '
        'primary care. 2nd ed. Geneva: World Health Organization; 2001.',
        url: 'https://www.who.int/publications/i/item/WHO-MSD-MSB-01.6a',
      ),
      SurveyReference(
        'Saunders JB, Aasland OG, Babor TF, de la Fuente JR, Grant M. '
        'Development of the Alcohol Use Disorders Identification Test (AUDIT): '
        'WHO Collaborative Project on Early Detection of Persons with Harmful '
        'Alcohol Consumption-II. Addiction. 1993;88(6):791-804.',
        doi: '10.1111/j.1360-0443.1993.tb02093.x',
      ),
      SurveyReference(
        'Bush K, Kivlahan DR, McDonell MB, Fihn SD, Bradley KA. The AUDIT '
        'Alcohol Consumption Questions (AUDIT-C): An effective brief screening '
        'test for problem drinking. Archives of Internal Medicine. '
        '1998;158(16):1789-1795.',
        doi: '10.1001/archinte.158.16.1789',
      ),
    ],
    adaptations: [
      'Participants who never drink skip to question 9, as the manual '
          'suggests for computerised versions. The skipped questions count as '
          'zero.',
      'The second skip in the manual, when questions 2 and 3 are both zero, '
          'is not used.',
    ],
    safetyNotice:
        'What a standard drink is differs between countries. Override the '
        'introduction to explain it with local examples. The manual also '
        'recommends changing the "six or more drinks" of question 3 where a '
        'standard drink is not 10 grams of alcohol.',
  );

  @override
  SurveyScorer get scorer => const AuditScorer();

  @override
  RPOrderedTask createTask() => steps.branchingTask(
    [
      steps.singleChoice('1', _answers, options: 'frequency_options'),
      steps.singleChoice('2', _answers, options: 'quantity_options'),
      for (final item in ['3', '4', '5', '6', '7', '8'])
        steps.singleChoice(item, _answers, options: 'occasion_options'),
      for (final item in ['9', '10'])
        steps.singleChoice(item, [0, 2, 4], options: 'concern_options'),
    ],
    jumps: {
      '1': {0: '9'},
    },
  );

  static const _answers = [0, 1, 2, 3, 4];
}

/// Scores the AUDIT, counting the questions skipped by non-drinkers as zero.
final class AuditScorer implements SurveyScorer {
  /// Creates the scorer.
  const AuditScorer();

  /// The scale with the three questions on consumption, called AUDIT-C.
  static const consumptionScale = 'audit_c';

  static const _skippedByNonDrinkers = {
    '2': 0,
    '3': 0,
    '4': 0,
    '5': 0,
    '6': 0,
    '7': 0,
    '8': 0,
  };

  static const _scales = ScaleScorer([
    Scale.total(
      ['1', '2', '3', '4', '5', '6', '7', '8', '9', '10'],
      bands: [
        ScoreBand('zone_1_low_risk', min: 0),
        ScoreBand('zone_2', min: 8),
        ScoreBand('zone_3', min: 16),
        ScoreBand('zone_4', min: 20),
      ],
    ),
    Scale(consumptionScale, ['1', '2', '3']),
  ]);

  @override
  Set<String> get scaleIds => _scales.scaleIds;

  @override
  SurveyScore score(SurveyAnswers answers) => _scales.score(
    answers['1'] == 0 ? answers.withDefaults(_skippedByNonDrinkers) : answers,
  );
}
