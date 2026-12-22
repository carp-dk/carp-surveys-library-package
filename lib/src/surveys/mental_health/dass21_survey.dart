import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';

/// The Depression Anxiety Stress Scales, short version (DASS-21).
///
/// 21 statements about the past week, giving separate scores for depression,
/// anxiety and stress. There is no total score.
final class Dass21Survey extends Survey {
  /// Creates the survey.
  const Dass21Survey();

  static const _itemCount = 21;

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'dass21',
    name: 'Depression Anxiety Stress Scales (DASS-21)',
    category: SurveyCategory.mentalHealth,
    sharedCategories: {SurveyCategory.stress},
    minutesToComplete: 5,
    expire: Duration(days: 1),
    recallPeriod: Duration(days: 7),
    license: SurveyLicense(
      name: 'Public domain',
      attribution:
          'S.H. Lovibond and P.F. Lovibond, Psychology Foundation of Australia',
      commercialUse: CommercialUse.allowed,
      url: 'https://www2.psy.unsw.edu.au/Dass/DASSFAQ.htm',
    ),
    references: [
      SurveyReference(
        'Lovibond SH, Lovibond PF. Manual for the Depression Anxiety Stress '
        'Scales. 2nd ed. Sydney: Psychology Foundation; 1995.',
        url: 'https://www2.psy.unsw.edu.au/Dass/DASSFAQ.htm',
      ),
      SurveyReference(
        'Henry JD, Crawford JR. The short-form version of the Depression '
        'Anxiety Stress Scales (DASS-21): Construct validity and normative '
        'data in a large non-clinical sample. British Journal of Clinical '
        'Psychology. 2005;44(2):227-239.',
        doi: '10.1348/014466505X29657',
      ),
    ],
    adaptations: ['One statement per page.'],
    safetyNotice:
        'Some statements are about hopelessness and life being meaningless. '
        'Decide before the study starts how to follow up on high scores.',
  );

  /// Every scale is the sum of seven items times two, so that the scores can
  /// be compared with the full 42-item version.
  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale(
      'depression',
      ['3', '5', '10', '13', '16', '17', '21'],
      multiplier: 2,
      bands: [
        ScoreBand('normal', min: 0),
        ScoreBand('mild', min: 10),
        ScoreBand('moderate', min: 14),
        ScoreBand('severe', min: 21),
        ScoreBand('extremely_severe', min: 28),
      ],
    ),
    Scale(
      'anxiety',
      ['2', '4', '7', '9', '15', '19', '20'],
      multiplier: 2,
      bands: [
        ScoreBand('normal', min: 0),
        ScoreBand('mild', min: 8),
        ScoreBand('moderate', min: 10),
        ScoreBand('severe', min: 15),
        ScoreBand('extremely_severe', min: 20),
      ],
    ),
    Scale(
      'stress',
      ['1', '6', '8', '11', '12', '14', '18'],
      multiplier: 2,
      bands: [
        ScoreBand('normal', min: 0),
        ScoreBand('mild', min: 15),
        ScoreBand('moderate', min: 19),
        ScoreBand('severe', min: 26),
        ScoreBand('extremely_severe', min: 34),
      ],
    ),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    for (var item = 1; item <= _itemCount; item++)
      steps.singleChoice('$item', [0, 1, 2, 3], footnote: 'stem'),
  ]);
}
