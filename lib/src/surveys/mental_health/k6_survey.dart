import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';

/// The Kessler Psychological Distress Scale, short version (K6).
///
/// Six questions about the past 30 days, giving a score from 0 to 24.
final class K6Survey extends Survey {
  /// Creates the survey.
  const K6Survey();

  static const _items = ['1', '2', '3', '4', '5', '6'];

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'k6',
    name: 'Kessler Psychological Distress Scale (K6)',
    category: SurveyCategory.mentalHealth,
    sharedCategories: {SurveyCategory.stress},
    minutesToComplete: 2,
    expire: Duration(days: 7),
    recallPeriod: Duration(days: 30),
    license: SurveyLicense(
      name: 'Copyrighted, free to use with credit to the author',
      attribution: '© Ronald C. Kessler, PhD',
      url: 'https://www.hcp.med.harvard.edu/ncs/k6_scales.php',
    ),
    references: [
      SurveyReference(
        'Kessler RC, Barker PR, Colpe LJ, Epstein JF, Gfroerer JC, Hiripi E, et '
        'al. Screening for serious mental illness in the general population. '
        'Archives of General Psychiatry. 2003;60(2):184-189.',
        doi: '10.1001/archpsyc.60.2.184',
      ),
      SurveyReference(
        'Kessler RC, Andrews G, Colpe LJ, Hiripi E, Mroczek DK, Normand SLT, et '
        'al. Short screening scales to monitor population prevalences and '
        'trends in non-specific psychological distress. Psychological '
        'Medicine. 2002;32(6):959-976.',
        doi: '10.1017/S0033291702006074',
      ),
    ],
    adaptations: [
      'One question per page, each with the full question text.',
      'Only the six scored questions are included, not the follow-up '
          'questions of the interview version.',
    ],
    safetyNotice:
        'Decide before the study starts how to follow up on participants with '
        'a high score.',
  );

  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale.total(
      _items,
      bands: [
        ScoreBand('below_cutoff', min: 0),
        ScoreBand('probable_serious_mental_illness', min: 13),
      ],
    ),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    for (final item in _items) steps.singleChoice(item, [4, 3, 2, 1, 0]),
  ]);
}
