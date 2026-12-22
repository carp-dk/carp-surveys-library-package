import 'dart:convert';
import 'dart:io';

import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:research_package/research_package.dart';

/// The folder with the translations of this package.
const translationsFolder = 'assets/lang';

/// The folder of every survey, and of the texts they share, by survey id.
final translationFolders = {
  'common': '$translationsFolder/common',
  for (final survey in CarpSurveys.all)
    survey.id:
        '$translationsFolder/${survey.metadata.category.id}/${survey.id}',
};

/// The languages there is a translation file for, for a survey or `common`.
Set<String> languagesOf(String id) => {
  for (final file in Directory(translationFolders[id]!).listSync())
    file.uri.pathSegments.last.replaceAll('.json', ''),
};

/// The translation file of a survey or `common`, as it is.
String translationFile(String id, String language) =>
    File('${translationFolders[id]}/$language.json').readAsStringSync();

/// The texts in the translation file of a survey or `common`, by full key.
Map<String, dynamic> textsOf(String id, String language) =>
    jsonDecode(translationFile(id, language)) as Map<String, dynamic>;

/// The translation keys used anywhere in [json].
Set<String> keysUsedIn(Object? json) => switch (json) {
  String() when json.startsWith('${Survey.translationNamespace}.') => {json},
  Map() => {for (final value in json.values) ...keysUsedIn(value)},
  List() => {for (final value in json) ...keysUsedIn(value)},
  _ => const {},
};

/// The folder with the images and videos of this package.
const mediaFolder = 'assets/media';

/// The paths of all images, videos and sounds in [task].
Set<String> mediaIn(RPOrderedTask task) => {
  for (final step in task.steps)
    if (step is RPInstructionStep) ...[
      ?step.imagePath,
      ?step.videoPath,
      ?step.audioPath,
    ] else if (step is RPQuestionStep)
      if (step.answerFormat case final RPImageChoiceAnswerFormat format)
        for (final choice in format.choices) choice.imageUrl,
};
