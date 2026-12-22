import 'dart:convert';

import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter/services.dart';
import 'package:research_package/research_package.dart';

/// A survey which is part of an app instead of this package, with images.
class AppSurvey extends Survey {
  const AppSurvey();

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'app_survey',
    name: 'A survey of the app',
    category: SurveyCategory.sleep,
    license: SurveyLicense.carp,
    references: [SurveyReference('The app')],
    media: [
      SurveyMedia('good.png', credit: 'The app'),
      SurveyMedia('bad.png', credit: 'The app'),
    ],
    minutesToComplete: 1,
    expire: Duration(days: 1),
  );

  @override
  String get translationsPath => 'assets/lang';

  @override
  String get mediaPath => 'assets/surveys/app_survey/media';

  @override
  RPOrderedTask createTask() => steps.task([
    steps.explanation('exercise', image: 'good.png'),
    steps.imageChoice('mood', {2: 'good.png', 1: 'bad.png'}),
  ]);
}

/// Has the files of this package and of [AppSurvey].
class AppBundle extends CachingAssetBundle {
  /// The file of an app also has other texts than the ones of the survey.
  static const _texts = {
    'app.title': 'My app',
    'survey.who5.title': 'How are you?',
    'survey.app_survey.title': 'Mood',
    'survey.app_survey.description': 'One question.',
    'survey.app_survey.introduction': 'How are you?',
    'survey.app_survey.explanations.exercise.title': 'First, breathe',
    'survey.app_survey.explanations.exercise.text': 'Slowly.',
    'survey.app_survey.items.mood': 'Choose a picture',
    'survey.app_survey.options.1': 'Bad',
    'survey.app_survey.options.2': 'Good',
  };

  static final _image = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA'
    '60e6kgAAAABJRU5ErkJggg==',
  );

  @override
  Future<ByteData> load(String key) async {
    if (key == 'assets/lang/en.json') {
      return ByteData.sublistView(utf8.encode(jsonEncode(_texts)));
    }
    if (key.startsWith('assets/surveys/app_survey/media/')) {
      return ByteData.sublistView(_image);
    }
    return rootBundle.load(key);
  }
}
