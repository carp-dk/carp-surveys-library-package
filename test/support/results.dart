import 'dart:convert';

import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:research_package/research_package.dart';

/// The result of [survey] when the participant gives [answers], by item.
///
/// Items which are left out are not answered.
RPTaskResult resultOf(Survey survey, Map<String, Object> answers) {
  final result = RPTaskResult(identifier: survey.id);
  for (final step in survey.createTask().questions) {
    result.setStepResultForIdentifier(
      step.identifier,
      _stepResult(survey, step, answers),
    );
  }
  return result;
}

/// [result] after it has been uploaded and downloaded again.
RPTaskResult throughJson(RPTaskResult result) => RPTaskResult.fromJson(
  jsonDecode(jsonEncode(result.toJson())) as Map<String, dynamic>,
);

RPStepResult _stepResult(
  Survey survey,
  RPQuestionStep step,
  Map<String, Object> answers,
) {
  final stepResult = RPStepResult(
    identifier: step.identifier,
    questionTitle: step.title,
    answerFormat: step.answerFormat,
  );
  if (step is RPFormStep) {
    for (final question in step.questions) {
      stepResult.setResultForIdentifier(
        question.identifier,
        _stepResult(survey, question, answers),
      );
    }
    return stepResult;
  }
  final item = step.identifier.substring('${survey.id}_'.length);
  return stepResult..setResult(_asGivenByTheUi(step, answers[item]));
}

/// The type of answer Research Package stores for each kind of question.
Object? _asGivenByTheUi(RPQuestionStep step, Object? answer) =>
    switch (step.answerFormat) {
      _ when answer == null => null,
      final RPChoiceAnswerFormat format => [
        for (final value in answer is List ? answer : [answer])
          format.choices.singleWhere((choice) => choice.value == value),
      ],
      final RPImageChoiceAnswerFormat format => format.choices.singleWhere(
        (choice) => choice.value == answer,
      ),
      RPIntegerAnswerFormat() => '$answer',
      RPSliderAnswerFormat() => (answer as num).toDouble(),
      _ => answer,
    };

/// Shortcuts to the steps of a task.
extension TaskSteps on RPOrderedTask {
  /// The steps with a question, in order.
  Iterable<RPQuestionStep> get questions => steps.whereType<RPQuestionStep>();
}
