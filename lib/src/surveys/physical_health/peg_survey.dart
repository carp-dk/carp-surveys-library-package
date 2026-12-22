import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';

/// The PEG scale of pain intensity and interference.
///
/// Three questions about the past week on **P**ain, **E**njoyment of life and
/// **G**eneral activity, giving a score from 0 to 10.
final class PegSurvey extends Survey {
  /// Creates the survey.
  const PegSurvey();

  static const _answers = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'peg',
    name: 'PEG Scale of Pain Intensity and Interference',
    category: SurveyCategory.physicalHealth,
    sharedCategories: {SurveyCategory.wellbeing},
    minutesToComplete: 1,
    expire: Duration(days: 1),
    recallPeriod: Duration(days: 7),
    license: SurveyLicense(
      name: 'Public domain',
      attribution: 'Erin E. Krebs and colleagues',
      commercialUse: CommercialUse.allowed,
    ),
    references: [
      SurveyReference(
        'Krebs EE, Lorenz KA, Bair MJ, Damush TM, Wu J, Sutherland JM, et al. '
        'Development and initial validation of the PEG, a three-item scale '
        'assessing pain intensity and interference. Journal of General '
        'Internal Medicine. 2009;24(6):733-738.',
        doi: '10.1007/s11606-009-0981-1',
      ),
    ],
    adaptations: [
      'The number is chosen from a list of 0 to 10. A slider would not register '
          'an answer of 0 unless it was moved first.',
    ],
  );

  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale.total(['1', '2', '3'], method: ScaleMethod.mean),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    steps.singleChoice('1', _answers, options: 'pain_options'),
    for (final item in ['2', '3'])
      steps.singleChoice(item, _answers, options: 'interference_options'),
  ]);
}
