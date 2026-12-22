import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/results.dart';

/// The rules are in the 2005 guidelines of the IPAQ Research Committee.
void main() {
  const inactive = {'vigorous_days': 0, 'moderate_days': 0, 'walking_days': 0};

  SurveyScore score(Map<String, Object> answers) => CarpSurveys.ipaqSf.score(
    resultOf(CarpSurveys.ipaqSf, {...inactive, ...answers}),
  )!;

  test('multiplies METs, days and minutes', () {
    final result = score({
      'vigorous_days': 2, 'vigorous_minutes': 30, //
      'moderate_days': 3, 'moderate_hours': 1,
      'walking_days': 5, 'walking_minutes': 20,
      'sitting_hours': 7, 'sitting_minutes': 30,
    });
    expect(result['vigorous']?.value, 480);
    expect(result['moderate']?.value, 720);
    expect(result['walking']?.value, closeTo(330, 1e-6));
    expect(result.total, closeTo(1530, 1e-6));
    expect(result.band, 'moderate');
    expect(result[IpaqSfScorer.sittingScale]?.value, 450);
  });

  test('is low without activity', () {
    expect(score({}).total, 0);
    expect(score({}).band, 'low');
  });

  group('is moderate with', () {
    test('three days of 20 minutes of vigorous activity', () {
      final result = score({'vigorous_days': 3, 'vigorous_minutes': 20});
      expect(result.total, 480);
      expect(result.band, 'moderate');
    });

    test('five days of 30 minutes of walking', () {
      final result = score({'walking_days': 5, 'walking_minutes': 30});
      expect(result.total, lessThan(600));
      expect(result.band, 'moderate');
    });

    test('five days of any activity and 600 MET-minutes', () {
      final answers = {
        'vigorous_days': 2, 'vigorous_minutes': 30, //
        'walking_days': 3, 'walking_minutes': 25,
      };
      expect(score(answers).band, 'moderate');
      expect(score({...answers, 'vigorous_minutes': 20}).band, 'low');
    });
  });

  group('is high with', () {
    test('three vigorous days and 1500 MET-minutes', () {
      final answers = {'vigorous_days': 3, 'vigorous_minutes': 63};
      expect(score(answers).band, 'high');
      expect(score({...answers, 'vigorous_minutes': 62}).band, 'moderate');
    });

    test('seven days of any activity and 3000 MET-minutes', () {
      final answers = {
        'moderate_days': 5, 'moderate_hours': 2, //
        'walking_days': 2, 'walking_hours': 2,
      };
      expect(score(answers).total, closeTo(3192, 1e-6));
      expect(score(answers).band, 'high');
    });
  });

  group('cleans the data by', () {
    test('ignoring activity of less than 10 minutes', () {
      expect(score({'walking_days': 7, 'walking_minutes': 9}).total, 0);
    });

    test('counting at most three hours a day per activity', () {
      final result = score({'moderate_days': 1, 'moderate_hours': 12});
      expect(result.total, 720);
    });

    test('leaving out more than 16 hours a day', () {
      final answers = {
        'moderate_days': 1, 'moderate_hours': 10, //
        'walking_days': 1, 'walking_hours': 6,
      };
      expect(score(answers).total, isNotNull);
      expect(score({...answers, 'walking_minutes': 1}).total, isNull);
    });

    test('reading 15 hours as 15 minutes', () {
      expect(score({'moderate_days': 1, 'moderate_hours': 15}).total, 60);
    });

    test('leaving out answers with a missing time', () {
      final result = score({'vigorous_days': 2, 'sitting_hours': 3});
      expect(result.total, isNull);
      expect(result[IpaqSfScorer.sittingScale]?.value, 180);
    });
  });
}
