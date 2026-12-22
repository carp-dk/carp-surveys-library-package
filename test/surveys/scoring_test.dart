import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/results.dart';

/// Worked examples, calculated by hand from the scoring rules of each survey.
void main() {
  Map<String, int> all(int items, int answer) => {
    for (var item = 1; item <= items; item++) '$item': answer,
  };

  SurveyScore score(Survey survey, Map<String, Object> answers) =>
      survey.score(resultOf(survey, answers))!;

  void expectBands(Survey survey, Map<int, String> bands) {
    final scorer = survey.scorer! as ScaleScorer;
    final total = scorer.scales.singleWhere((scale) => scale.id == 'total');
    bands.forEach((value, band) {
      expect(ScoreBand.find(total.bands, value)?.id, band, reason: '$value');
    });
  }

  test('WHO-5', () {
    expect(score(CarpSurveys.who5, all(5, 5)).total, 100);
    final low = score(CarpSurveys.who5, {...all(5, 2), '1': 4});
    expect(low['raw']?.value, 12);
    expect(low.total, 48);
    expect(low.band, 'poor');
    expect(score(CarpSurveys.who5, {...all(5, 3), '1': 1}).band, 'adequate');
  });

  test('SWLS', () {
    expect(score(CarpSurveys.swls, all(5, 7)).total, 35);
    expect(score(CarpSurveys.swls, all(5, 4)).band, 'neutral');
    expectBands(CarpSurveys.swls, {
      9: 'extremely_dissatisfied',
      10: 'dissatisfied',
      19: 'slightly_dissatisfied',
      21: 'slightly_satisfied',
      30: 'satisfied',
      31: 'extremely_satisfied',
    });
  });

  test('HRQOL-4 has at most 30 unhealthy days', () {
    final some = score(CarpSurveys.hrqol4, {
      'physical_days': 4,
      'mental_days': 2,
    });
    expect(some.total, 6);
    expect(some['general_health'], isNull);
    final many = {'physical_days': 30, 'mental_days': 30};
    expect(score(CarpSurveys.hrqol4, many).total, 30);
  });

  test('PHQ-9', () {
    final result = score(CarpSurveys.phq9, {...all(9, 1), '9': 0});
    expect(result.total, 8);
    expect(result.band, 'mild');
    expect(result[Phq9Survey.suicidalIdeationScale]?.value, 0);
    expect(score(CarpSurveys.phq9, all(9, 3)).total, 27);
    expectBands(CarpSurveys.phq9, {
      4: 'minimal',
      5: 'mild',
      10: 'moderate',
      15: 'moderately_severe',
      20: 'severe',
    });
  });

  test('PHQ-9 does not score the question on difficulty', () {
    final answers = {...all(9, 0), 'difficulty': 3};
    expect(score(CarpSurveys.phq9, answers).total, 0);
  });

  test('PHQ-4', () {
    final result = score(CarpSurveys.phq4, {'1': 3, '2': 2, '3': 0, '4': 1});
    expect(result.total, 6);
    expect(result.band, 'moderate');
    expect(result['anxiety']?.band, 'positive');
    expect(result['depression']?.band, 'negative');
  });

  test('GAD-7', () {
    expect(score(CarpSurveys.gad7, all(7, 3)).total, 21);
    expectBands(CarpSurveys.gad7, {
      4: 'minimal',
      9: 'mild',
      10: 'moderate',
      15: 'severe',
    });
  });

  test('DASS-21', () {
    final result = score(CarpSurveys.dass21, {
      ...all(21, 0),
      for (final depression in [3, 5, 10, 13, 16, 17, 21]) '$depression': 2,
      for (final anxiety in [2, 4, 7, 9]) '$anxiety': 1,
    });
    expect(result['depression']?.value, 28);
    expect(result['depression']?.band, 'extremely_severe');
    expect(result['anxiety']?.value, 8);
    expect(result['anxiety']?.band, 'mild');
    expect(result['stress']?.value, 0);
    expect(result.total, isNull);
  });

  test('K6', () {
    expect(score(CarpSurveys.k6, all(6, 2)).band, 'below_cutoff');
    final high = score(CarpSurveys.k6, {...all(6, 2), '1': 3});
    expect(high.total, 13);
    expect(high.band, 'probable_serious_mental_illness');
  });

  test('BFI-10', () {
    final result = score(CarpSurveys.bfi10, {
      ...all(10, 3),
      '1': 1,
      '6': 5,
      '2': 4,
      '7': 5,
    });
    expect(result['extraversion']?.value, 5);
    expect(result['agreeableness']?.value, 2.5);
    expect(result['openness']?.value, 3);
  });

  test('RSES', () {
    final best = {for (final item in all(10, 3).keys) item: 3};
    for (final reversed in ['2', '5', '6', '8', '9']) {
      best[reversed] = 0;
    }
    expect(score(CarpSurveys.rses, best).total, 30);
    expect(score(CarpSurveys.rses, all(10, 3)).total, 15);
  });

  test('PEG', () {
    expect(score(CarpSurveys.peg, {'1': 7, '2': 5, '3': 6}).total, 6);
  });

  test('SUS', () {
    expect(score(CarpSurveys.sus, all(10, 3)).total, 50);
    final best = {
      for (var item = 1; item <= 10; item++) '$item': item.isOdd ? 5 : 1,
    };
    expect(score(CarpSurveys.sus, best).total, 100);
    expect(score(CarpSurveys.sus, {...best, '2': 2}).total, 97.5);
  });

  test('NASA-TLX', () {
    final result = score(CarpSurveys.nasaTlx, {
      'mental_demand': 80,
      'physical_demand': 20,
      'temporal_demand': 60,
      'performance': 30,
      'effort': 70,
      'frustration': 40,
    });
    expect(result.total, 50);
    expect(result['effort']?.value, 70);
  });

  test('surveys which are not instruments are not scored', () {
    final unscored = CarpSurveys.all.where((survey) => survey.scorer == null);
    expect(unscored, [
      CarpSurveys.dailySleep,
      CarpSurveys.dailyStress,
      CarpSurveys.dailySymptoms,
      CarpSurveys.cvdEvent,
      CarpSurveys.demographics,
    ]);
  });
}
