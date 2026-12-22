import 'package:flutter/foundation.dart';
import 'package:research_package/research_package.dart';

import '../scoring/survey_answers.dart';
import '../scoring/survey_score.dart';
import '../scoring/survey_scorer.dart';
import '../steps/survey_step_builder.dart';
import 'survey_media.dart';
import 'survey_metadata.dart';

/// A ready-made survey.
///
/// Show it with `RPUITask(task: survey.createTask())`, or put the task in a
/// CARP study protocol. The texts are translation keys, so the app also needs
/// a `SurveyLocalizationLoader`.
///
/// Extend this class to add a survey to the library, or to use your own survey
/// together with the ones in the library.
abstract class Survey {
  /// Allows subclasses to be constant.
  const Survey();

  /// The start of every translation key, as in the files of CARP studies.
  static const translationNamespace = 'survey';

  /// The folder with the translations which come with this package.
  static const packageTranslationsPath =
      'packages/carp_surveys_library_package/assets/lang';

  /// The folder with the images and videos which come with this package.
  static const packageMediaPath =
      'packages/carp_surveys_library_package/assets/media';

  /// Name, categories, licence, references and languages of the survey.
  SurveyMetadata get metadata;

  /// Creates the task to show to the participant.
  ///
  /// Every call returns a new task, so changing it does not affect others.
  RPOrderedTask createTask();

  /// Calculates the scores, or `null` if the survey is not scored.
  SurveyScorer? get scorer => null;

  /// The asset folder with one `<languageCode>.json` file per language.
  ///
  /// The files have the full [textKey] of every text. Override this for surveys
  /// which are not part of this package, for example with `assets/lang` if the
  /// texts are in the files of the app.
  String get translationsPath =>
      '$packageTranslationsPath/${metadata.category.id}/$id';

  /// The asset folder with the images and videos of the survey.
  ///
  /// Override this for surveys which are not part of this package.
  String get mediaPath => '$packageMediaPath/$id';

  /// The unique identifier, which is also the identifier of the task.
  String get id => metadata.id;

  /// The translation key of the title.
  String get title => textKey('title');

  /// The translation key of the description.
  String get description => textKey('description');

  /// How long it typically takes to fill in the survey.
  int get minutesToComplete => metadata.minutesToComplete;

  /// A suggestion for how long the survey stays available to a participant.
  Duration get expire => metadata.expire;

  /// The translation key of the text at [path], such as `survey.who5.items.1`.
  String textKey(String path) => '$translationNamespace.$id.$path';

  /// The full path of [file] in [mediaPath], or [file] if it is a web address.
  String mediaFile(String file) =>
      SurveyMedia.isWebAddress(file) ? file : '$mediaPath/$file';

  /// The step identifier of [item], which is also its key in the results.
  String stepId(String item) => '${id}_$item';

  /// Calculates the scores of [result].
  ///
  /// Returns `null` if the survey is not scored. A scale with unanswered
  /// questions is left out of the scores.
  SurveyScore? score(RPTaskResult result) =>
      scorer?.score(SurveyAnswers.fromResult(result, surveyId: id));

  /// Creates the steps of this survey.
  @protected
  SurveyStepBuilder get steps => SurveyStepBuilder(this);

  @override
  String toString() => '$runtimeType($id)';
}
