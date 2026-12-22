import 'scale.dart';
import 'survey_answers.dart';
import 'survey_score.dart';

/// Turns the answers of a survey into scores.
///
/// Use a [ScaleScorer] if the scores are sums or means, which most are.
abstract interface class SurveyScorer {
  /// The names of the scales this scorer calculates.
  Set<String> get scaleIds;

  /// Scores [answers].
  ///
  /// Scales with unanswered questions are left out. Missing answers are never
  /// guessed, as how to handle them is up to the analysis plan of the study.
  SurveyScore score(SurveyAnswers answers);
}

/// Scores a survey where every score is a sum or a mean of answers.
class ScaleScorer implements SurveyScorer {
  /// Creates a scorer which calculates all [scales].
  const ScaleScorer(this.scales);

  /// The scales to calculate.
  final List<Scale> scales;

  @override
  Set<String> get scaleIds => {for (final scale in scales) scale.id};

  @override
  SurveyScore score(SurveyAnswers answers) => SurveyScore(answers.surveyId, {
    for (final scale in scales) scale.id: ?scale.score(answers),
  });
}
