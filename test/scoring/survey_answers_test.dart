import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:research_package/research_package.dart';

import '../support/app_survey.dart';
import '../support/results.dart';

void main() {
  setUpAll(ResearchPackage.ensureInitialized);

  SurveyAnswers read(Survey survey, RPTaskResult result) =>
      SurveyAnswers.fromResult(result, surveyId: survey.id);

  final forms = <String, RPTaskResult Function(RPTaskResult)>{
    'straight from the app': (result) => result,
    'after a round trip through JSON': throughJson,
  };

  forms.forEach((form, convert) {
    group(form, () {
      test('reads single choices', () {
        const survey = CarpSurveys.who5;
        final answers = read(survey, convert(resultOf(survey, {'1': 4})));
        expect(answers['1'], 4);
        expect(answers['2'], isNull);
      });

      test('reads multiple choices', () {
        const survey = CarpSurveys.dailySymptoms;
        final result = resultOf(survey, {
          'symptoms': [3, 10],
        });
        expect(read(survey, convert(result)).all('symptoms'), [3, 10]);
      });

      test('reads chosen images', () {
        const survey = AppSurvey();
        final result = resultOf(survey, {'mood': 2});
        expect(read(survey, convert(result))['mood'], 2);
      });

      test('reads whole numbers, which are stored as text', () {
        const survey = CarpSurveys.hrqol4;
        final result = resultOf(survey, {'mental_days': 12});
        expect(read(survey, convert(result))['mental_days'], 12);
      });

      test('reads sliders', () {
        const survey = CarpSurveys.dailyStress;
        final result = resultOf(survey, {'level': 7});
        expect(read(survey, convert(result))['level'], 7);
      });

      test('reads questions inside a form', () {
        const survey = CarpSurveys.ipaqSf;
        final result = resultOf(survey, {'walking_minutes': 45});
        expect(read(survey, convert(result))['walking_minutes'], 45);
      });
    });
  });

  test('ignores the answers of other surveys', () {
    final result = resultOf(CarpSurveys.phq9, {'1': 3});
    expect(read(CarpSurveys.phq4, result)['1'], isNull);
  });

  test('only uses defaults for items without an answer', () {
    const answers = SurveyAnswers('s', {
      'a': [1],
      'b': [],
    });
    final filled = answers.withDefaults({'a': 9, 'b': 9});
    expect(filled['a'], 1);
    expect(filled['b'], 9);
  });
}
