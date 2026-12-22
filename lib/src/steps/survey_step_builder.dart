import 'package:research_package/research_package.dart';

import '../model/survey.dart';
import 'media_paths.dart';

/// Creates the steps of a [survey] with the right identifiers and texts.
///
/// The question of item `1` has the step identifier `<survey id>_1`, and its
/// text is at `items.1` in the translation files.
class SurveyStepBuilder {
  /// Creates a builder for [survey].
  const SurveyStepBuilder(this.survey);

  /// The survey to create steps for.
  final Survey survey;

  static const _common = '${Survey.translationNamespace}.common';

  /// The hint shown below sliders.
  ///
  /// A slider starts at its lowest value but only counts as answered once it
  /// has been moved, which participants cannot guess.
  static const sliderHint = '$_common.slider_hint';

  /// A task with an introduction, the [questions], and a closing page.
  RPOrderedTask task(List<RPStep> questions) =>
      RPOrderedTask(identifier: survey.id, steps: _frame(questions));

  /// Like [task], but some answers lead to a question further on.
  ///
  /// [jumps] maps an item to the item each of its answer values leads to. Any
  /// other value leads to the next question.
  RPNavigableOrderedTask branchingTask(
    List<RPStep> questions, {
    required Map<String, Map<int, String>> jumps,
  }) {
    final task = RPNavigableOrderedTask(
      identifier: survey.id,
      steps: _frame(questions),
    );
    jumps.forEach((item, targets) {
      task.setNavigationRuleForTriggerStepIdentifier(
        RPStepJumpRule(
          answerMap: targets.map(
            (value, target) => MapEntry(value, survey.stepId(target)),
          ),
        ),
        survey.stepId(item),
      );
    });
    return task;
  }

  /// A page which explains something before the next question.
  ///
  /// Its title and text are at `explanations.<item>` in the translation files.
  /// The [image], [video] and [audio] are files in the media folder of the
  /// survey, or web addresses.
  RPInstructionStep explanation(
    String item, {
    String? image,
    String? video,
    String? audio,
  }) => RPInstructionStep(
    identifier: survey.stepId(item),
    title: survey.textKey('explanations.$item.title'),
    text: survey.textKey('explanations.$item.text'),
    imagePath: image == null ? null : survey.mediaFile(image),
    videoPath: video == null ? null : survey.mediaFile(video),
    audioPath: audio == null ? null : survey.audioPath(audio),
  );

  /// A question where one of the answers can be chosen.
  RPQuestionStep singleChoice(
    String item,
    Iterable<int> values, {
    String options = 'options',
    String? footnote,
  }) => question(
    item,
    RPChoiceAnswerFormat(
      answerStyle: RPChoiceAnswerStyle.SingleChoice,
      choices: choices(values, options: options),
    ),
    footnote: footnote,
  );

  /// A question where several of the answers can be chosen.
  RPQuestionStep multipleChoice(
    String item,
    Iterable<int> values, {
    String options = 'options',
  }) => question(
    item,
    RPChoiceAnswerFormat(
      answerStyle: RPChoiceAnswerStyle.MultipleChoice,
      choices: choices(values, options: options),
    ),
  );

  /// A question where one of the [images] can be chosen.
  ///
  /// [images] maps each answer value to a file in the media folder of the
  /// survey. The text at `<options>.<value>` is shown below a chosen image.
  RPQuestionStep imageChoice(
    String item,
    Map<int, String> images, {
    String options = 'options',
    String? footnote,
  }) => question(
    item,
    RPImageChoiceAnswerFormat(
      choices: [
        for (final MapEntry(key: value, value: file) in images.entries)
          RPImageChoice(
            imageUrl: survey.choiceImagePath(file),
            value: value,
            description: survey.textKey('$options.$value'),
          ),
      ],
    ),
    footnote: footnote,
  );

  /// A question with any [format].
  ///
  /// The [footnote] is a path in the translation files or a full key.
  RPQuestionStep question(
    String item,
    RPAnswerFormat format, {
    bool optional = false,
    String? footnote,
  }) => RPQuestionStep(
    identifier: survey.stepId(item),
    title: survey.textKey('items.$item'),
    answerFormat: format,
    optional: optional,
    footnote: footnote == null || footnote.startsWith(_common)
        ? footnote
        : survey.textKey(footnote),
  );

  /// Answers with the text at `<options>.<value>` for each of the [values].
  List<RPChoice> choices(Iterable<int> values, {String options = 'options'}) =>
      [
        for (final value in values)
          RPChoice(text: survey.textKey('$options.$value'), value: value),
      ];

  List<RPStep> _frame(List<RPStep> questions) => [
    RPInstructionStep(
      identifier: survey.stepId('introduction'),
      title: survey.title,
      text: survey.textKey('introduction'),
    ),
    ...questions,
    RPCompletionStep(
      identifier: survey.stepId('completion'),
      title: '$_common.completion.title',
      text: '$_common.completion.text',
    ),
  ];
}
