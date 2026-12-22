import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';

/// The World Health Organization-Five Well-Being Index (WHO-5).
///
/// Five statements about the last two weeks, giving a well-being score from 0
/// to 100.
final class Who5Survey extends Survey {
  /// Creates the survey.
  const Who5Survey();

  static const _items = ['1', '2', '3', '4', '5'];

  static const _officialSource =
      'WHO publication page of the WHO-5. Translated before 2024 by the '
      'Psychiatric Centre North Zealand; the English version is binding.';

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'who5',
    name: 'WHO-5 Well-Being Index',
    category: SurveyCategory.wellbeing,
    sharedCategories: {SurveyCategory.mentalHealth},
    minutesToComplete: 1,
    expire: Duration(days: 1),
    recallPeriod: Duration(days: 14),
    license: SurveyLicense(
      name: 'CC BY-NC-SA 3.0 IGO',
      attribution:
          'World Health Organization. The World Health Organization-Five '
          'Well-Being Index (WHO-5). Geneva: World Health Organization; 2024. '
          'License: CC-BY-NC-SA 3.0 IGO',
      commercialUse: CommercialUse.prohibited,
      url: 'https://creativecommons.org/licenses/by-nc-sa/3.0/igo/',
    ),
    references: [
      SurveyReference(
        'World Health Organization. The World Health Organization-Five '
        'Well-Being Index (WHO-5). Geneva: World Health Organization; 2024.',
        url: 'https://www.who.int/publications/m/item/WHO-UCN-MSD-MHE-2024.01',
      ),
      SurveyReference(
        'Topp CW, Østergaard SD, Søndergaard S, Bech P. The WHO-5 Well-Being '
        'Index: a systematic review of the literature. Psychotherapy and '
        'Psychosomatics. 2015;84(3):167-176.',
        doi: '10.1159/000376585',
      ),
    ],
    translations: [
      SurveyTranslation.originalEnglish(),
      SurveyTranslation(
        'da',
        TranslationStatus.official,
        source: _officialSource,
      ),
      SurveyTranslation(
        'de',
        TranslationStatus.official,
        source: _officialSource,
      ),
      SurveyTranslation(
        'es',
        TranslationStatus.official,
        source: '$_officialSource Two typing errors in the form are corrected.',
      ),
      SurveyTranslation(
        'fr',
        TranslationStatus.official,
        source: _officialSource,
      ),
    ],
    adaptations: [
      'One statement per page. In the translations, the heading of the form '
          '("In the last two weeks ...") is repeated in every statement.',
      'The worked example in the instructions is left out.',
    ],
  );

  /// The raw score (0-25) and the total, which is the raw score times four.
  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale('raw', _items),
    Scale.total(
      _items,
      multiplier: 4,
      bands: [ScoreBand('poor', min: 0), ScoreBand('adequate', min: 50)],
    ),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    for (final item in _items) steps.singleChoice(item, [5, 4, 3, 2, 1, 0]),
  ]);
}
