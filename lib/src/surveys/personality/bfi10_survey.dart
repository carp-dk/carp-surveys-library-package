import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';

/// The Big Five Inventory-10 (BFI-10).
///
/// Ten statements about personality, giving a score from 1 to 5 for each of the
/// five traits.
final class Bfi10Survey extends Survey {
  /// Creates the survey.
  const Bfi10Survey();

  static const _itemCount = 10;

  /// Lowest plus highest answer.
  static const _reverseFrom = 6;

  static const _translationSource =
      'Used in a CARP study. This is not the published translation, and the '
      'middle answers are plain "disagree" and "agree" instead of "a little".';

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'bfi10',
    name: 'Big Five Inventory-10 (BFI-10)',
    category: SurveyCategory.personality,
    minutesToComplete: 2,
    expire: Duration(days: 7),
    license: SurveyLicense(
      name: 'CC BY 4.0 for the 2013 article with the inventory',
      attribution: 'Beatrice Rammstedt and Oliver P. John',
      url: 'https://creativecommons.org/licenses/by/4.0/',
    ),
    references: [
      SurveyReference(
        'Rammstedt B, John OP. Measuring personality in one minute or less: A '
        '10-item short version of the Big Five Inventory in English and '
        'German. Journal of Research in Personality. 2007;41(1):203-212.',
        doi: '10.1016/j.jrp.2006.02.001',
      ),
      SurveyReference(
        'Rammstedt B, Kemper CJ, Klein MC, Beierlein C, Kovaleva A. A short '
        'scale for assessing the Big Five dimensions of personality: 10 item '
        'Big Five Inventory (BFI-10). methods, data, analyses. '
        '2013;7(2):233-249.',
        doi: '10.12758/mda.2013.013',
      ),
    ],
    translations: [
      SurveyTranslation.originalEnglish(),
      SurveyTranslation(
        'da',
        TranslationStatus.community,
        source: _translationSource,
      ),
      SurveyTranslation(
        'de',
        TranslationStatus.community,
        source: '$_translationSource A validated German version exists.',
      ),
      SurveyTranslation(
        'es',
        TranslationStatus.community,
        source: _translationSource,
      ),
    ],
    adaptations: [
      'One statement per page, each starting with "I see myself as someone '
          'who".',
    ],
  );

  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale(
      'extraversion',
      ['1', '6'],
      method: ScaleMethod.mean,
      reversedItems: {'1'},
      reverseFrom: _reverseFrom,
    ),
    Scale(
      'agreeableness',
      ['2', '7'],
      method: ScaleMethod.mean,
      reversedItems: {'7'},
      reverseFrom: _reverseFrom,
    ),
    Scale(
      'conscientiousness',
      ['3', '8'],
      method: ScaleMethod.mean,
      reversedItems: {'3'},
      reverseFrom: _reverseFrom,
    ),
    Scale(
      'neuroticism',
      ['4', '9'],
      method: ScaleMethod.mean,
      reversedItems: {'4'},
      reverseFrom: _reverseFrom,
    ),
    Scale(
      'openness',
      ['5', '10'],
      method: ScaleMethod.mean,
      reversedItems: {'5'},
      reverseFrom: _reverseFrom,
    ),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    for (var item = 1; item <= _itemCount; item++)
      steps.singleChoice('$item', [1, 2, 3, 4, 5]),
  ]);
}
