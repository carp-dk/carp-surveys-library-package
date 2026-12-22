import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';

/// The System Usability Scale (SUS).
///
/// Ten statements about a system, giving a usability score from 0 to 100.
final class SusSurvey extends Survey {
  /// Creates the survey.
  const SusSurvey();

  static const _items = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '10'];

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'sus',
    name: 'System Usability Scale (SUS)',
    category: SurveyCategory.usability,
    minutesToComplete: 2,
    expire: Duration(days: 7),
    license: SurveyLicense(
      name: 'Free to use with credit to the source',
      attribution: 'John Brooke, Digital Equipment Corporation',
      commercialUse: CommercialUse.allowed,
    ),
    references: [
      SurveyReference(
        'Brooke J. SUS: A "quick and dirty" usability scale. In: Jordan PW, '
        'Thomas B, Weerdmeester BA, McClelland IL, editors. Usability '
        'Evaluation in Industry. London: Taylor & Francis; 1996. p. 189-194.',
      ),
    ],
    adaptations: ['One statement per page.'],
  );

  /// An odd item counts as the answer minus 1, an even item as 5 minus the
  /// answer. Reversing the even items as 6 minus the answer makes that 1 too
  /// many for each of the 10 items, which is what the offset is for.
  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale.total(
      _items,
      reversedItems: {'2', '4', '6', '8', '10'},
      reverseFrom: 6,
      offset: -10,
      multiplier: 2.5,
    ),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    for (final item in _items) steps.singleChoice(item, [1, 2, 3, 4, 5]),
  ]);
}
