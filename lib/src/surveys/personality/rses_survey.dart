import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';

/// The Rosenberg Self-Esteem Scale (RSES).
///
/// Ten statements about self-worth, giving a score from 0 to 30.
final class RsesSurvey extends Survey {
  /// Creates the survey.
  const RsesSurvey();

  static const _items = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '10'];

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'rses',
    name: 'Rosenberg Self-Esteem Scale (RSES)',
    category: SurveyCategory.personality,
    sharedCategories: {SurveyCategory.mentalHealth},
    minutesToComplete: 2,
    expire: Duration(days: 7),
    license: SurveyLicense(
      name: 'Public domain',
      attribution: 'Morris Rosenberg',
      commercialUse: CommercialUse.allowed,
      url: 'https://socy.umd.edu/about-us/using-rosenberg-self-esteem-scale',
    ),
    references: [
      SurveyReference(
        'Rosenberg M. Society and the adolescent self-image. Princeton, NJ: '
        'Princeton University Press; 1965.',
      ),
    ],
    adaptations: ['One statement per page.'],
  );

  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale.total(
      _items,
      reversedItems: {'2', '5', '6', '8', '9'},
      reverseFrom: 3,
    ),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    for (final item in _items) steps.singleChoice(item, [3, 2, 1, 0]),
  ]);
}
