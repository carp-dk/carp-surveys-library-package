import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:research_package/research_package.dart';

import '../support/app_survey.dart';

const _website = 'https://example.org/file';

/// A survey with its files in this package.
class _PackageSurvey extends AppSurvey {
  const _PackageSurvey();

  @override
  String get mediaPath => '${Survey.packageMediaPath}/$id';
}

void main() {
  const inApp = SurveyStepBuilder(AppSurvey());
  const inPackage = SurveyStepBuilder(_PackageSurvey());

  test('files are in the media folder of the survey', () {
    final step = inApp.explanation('a', image: 'a.png', video: 'a.mp4');
    expect(step.imagePath, 'assets/surveys/app_survey/media/a.png');
    expect(step.videoPath, 'assets/surveys/app_survey/media/a.mp4');
    expect(
      inPackage.explanation('a', image: 'a.png').imagePath,
      'packages/carp_surveys_library_package/assets/media/app_survey/a.png',
    );
  });

  test('web addresses stay the same', () {
    final step = inPackage.explanation(
      'a',
      image: _website,
      video: _website,
      audio: _website,
    );
    expect({step.imagePath, step.videoPath, step.audioPath}, {_website});
  });

  test('explanations have no media unless given', () {
    final step = inApp.explanation('a');
    expect(
      [step.imagePath, step.videoPath, step.audioPath],
      [null, null, null],
    );
  });

  test('sounds have the path Research Package expects', () {
    final step = inApp.explanation('a', audio: 'a.mp3');
    expect(step.audioPath, 'surveys/app_survey/media/a.mp3');
  });

  test('sounds in a package are refused, as they cannot be played', () {
    expect(
      () => inPackage.explanation('a', audio: 'a.mp3'),
      throwsArgumentError,
    );
  });

  test('image choices have a value, an image and a text', () {
    final step = inApp.imageChoice('mood', {2: 'good.png', 1: 'bad.png'});
    final choices = (step.answerFormat as RPImageChoiceAnswerFormat).choices;
    expect(choices.map((choice) => choice.value), [2, 1]);
    expect(choices.first.imageUrl, 'assets/surveys/app_survey/media/good.png');
    expect(choices.first.description, 'survey.app_survey.options.2');
  });

  test('image choices from a website are refused, as they are not shown', () {
    expect(() => inApp.imageChoice('mood', {1: _website}), throwsArgumentError);
  });
}
