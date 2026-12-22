import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';

/// The Satisfaction With Life Scale (SWLS).
///
/// Five statements about life as a whole, giving a score from 5 to 35.
final class SwlsSurvey extends Survey {
  /// Creates the survey.
  const SwlsSurvey();

  static const _items = ['1', '2', '3', '4', '5'];

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'swls',
    name: 'Satisfaction With Life Scale (SWLS)',
    category: SurveyCategory.wellbeing,
    minutesToComplete: 1,
    expire: Duration(days: 7),
    license: SurveyLicense(
      name: 'Copyrighted, free to use with credit to the authors',
      attribution:
          'Ed Diener, Robert A. Emmons, Randy J. Larsen and Sharon Griffin',
      url: 'https://labs.psychology.illinois.edu/~ediener/SWLS.html',
    ),
    references: [
      SurveyReference(
        'Diener E, Emmons RA, Larsen RJ, Griffin S. The Satisfaction With Life '
        'Scale. Journal of Personality Assessment. 1985;49(1):71-75.',
        doi: '10.1207/s15327752jpa4901_13',
      ),
    ],
    translations: [
      SurveyTranslation.originalEnglish(),
      SurveyTranslation(
        'da',
        TranslationStatus.official,
        source: "The Danish form linked from the author's site.",
      ),
    ],
    adaptations: [
      'One statement per page, and the instructions ask to choose an answer '
          'instead of writing a number.',
    ],
  );

  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale.total(
      _items,
      bands: [
        ScoreBand('extremely_dissatisfied', min: 5),
        ScoreBand('dissatisfied', min: 10),
        ScoreBand('slightly_dissatisfied', min: 15),
        ScoreBand('neutral', min: 20),
        ScoreBand('slightly_satisfied', min: 21),
        ScoreBand('satisfied', min: 26),
        ScoreBand('extremely_satisfied', min: 31),
      ],
    ),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    for (final item in _items) steps.singleChoice(item, [1, 2, 3, 4, 5, 6, 7]),
  ]);
}
