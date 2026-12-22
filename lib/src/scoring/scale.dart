import 'score_band.dart';
import 'survey_answers.dart';
import 'survey_score.dart';

/// How the answers of a [Scale] are combined.
enum ScaleMethod {
  /// Add the answers.
  sum,

  /// Take the average of the answers.
  mean,
}

/// A score calculated from a number of items.
///
/// The score is `(sum or mean of the items + offset) * multiplier`.
class Scale {
  /// Creates a scale called [id] over [items].
  const Scale(
    this.id,
    this.items, {
    this.method = ScaleMethod.sum,
    this.reversedItems = const {},
    this.reverseFrom = 0,
    this.offset = 0,
    this.multiplier = 1,
    this.bands = const [],
  });

  /// A scale over all [items] of the survey.
  const Scale.total(
    List<String> items, {
    ScaleMethod method = ScaleMethod.sum,
    Set<String> reversedItems = const {},
    num reverseFrom = 0,
    num offset = 0,
    num multiplier = 1,
    List<ScoreBand> bands = const [],
  }) : this(
         SurveyScore.totalScale,
         items,
         method: method,
         reversedItems: reversedItems,
         reverseFrom: reverseFrom,
         offset: offset,
         multiplier: multiplier,
         bands: bands,
       );

  /// The name of the scale.
  final String id;

  /// The items that count towards the score.
  final List<String> items;

  /// How the items are combined.
  final ScaleMethod method;

  /// The items where a high answer means a low score.
  final Set<String> reversedItems;

  /// The lowest plus the highest answer. A reversed item counts as this number
  /// minus the answer.
  final num reverseFrom;

  /// Added to the sum or mean before multiplying.
  final num offset;

  /// Multiplied with the sum or mean, after adding the [offset].
  final num multiplier;

  /// The named ranges of the score, from low to high.
  final List<ScoreBand> bands;

  /// Calculates the score, or returns `null` if an item is not answered.
  ScaleScore? score(SurveyAnswers answers) {
    num sum = 0;
    for (final item in items) {
      final answer = answers[item];
      if (answer == null) return null;
      sum += reversedItems.contains(item) ? reverseFrom - answer : answer;
    }
    final combined = method == ScaleMethod.sum ? sum : sum / items.length;
    final value = (combined + offset) * multiplier;
    return ScaleScore(value, band: ScoreBand.find(bands, value)?.id);
  }
}
