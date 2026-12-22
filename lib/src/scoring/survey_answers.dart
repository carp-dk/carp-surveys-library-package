import 'package:research_package/research_package.dart';

/// The answers given in a survey, by item.
///
/// Reads both results straight from `RPUITask` and results which have been
/// stored as JSON, where choices and the questions in a form are maps.
class SurveyAnswers {
  /// Creates answers from the numbers chosen or entered for each item.
  const SurveyAnswers(this.surveyId, this._values);

  /// Reads the answers of the survey with [surveyId] from [result].
  factory SurveyAnswers.fromResult(
    RPTaskResult result, {
    required String surveyId,
  }) {
    final values = <String, List<num>>{};
    final prefix = '${surveyId}_';

    void read(Map<String, dynamic> steps) => steps.forEach((id, step) {
      final results = _resultsOf(step);
      if (results == null) return;
      if (id.startsWith(prefix)) {
        values[id.substring(prefix.length)] = _numbers(results['answer']);
      }
      // The result of a form holds the results of its questions.
      read(results);
    });

    read(result.results);
    return SurveyAnswers(surveyId, values);
  }

  /// The survey the answers belong to.
  final String surveyId;

  final Map<String, List<num>> _values;

  /// The answer to [item] as a number, or `null` if it was not answered.
  num? operator [](String item) => _values[item]?.firstOrNull;

  /// All answers to a multiple choice [item].
  List<num> all(String item) => _values[item] ?? const [];

  /// The same answers, with [defaults] for the items without an answer.
  SurveyAnswers withDefaults(Map<String, num> defaults) =>
      SurveyAnswers(surveyId, {
        ..._values,
        for (final MapEntry(key: item, :value) in defaults.entries)
          if (this[item] == null) item: [value],
      });

  /// What is in the result of a step, or `null` if [step] is not one.
  static Map<String, dynamic>? _resultsOf(Object? step) => switch (step) {
    RPStepResult() => step.results,
    {'results': final Map<String, dynamic> results} => results,
    _ => null,
  };

  static List<num> _numbers(Object? answer) => switch (answer) {
    null => const [],
    num() => [answer],
    RPChoice() => [answer.value],
    RPImageChoice() => _numbers(answer.value),
    String() => [?num.tryParse(answer.trim())],
    Map() => _numbers(answer['value']),
    Iterable() => [for (final part in answer) ..._numbers(part)],
    _ => const [],
  };
}
