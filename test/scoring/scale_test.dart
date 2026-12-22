import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const answers = SurveyAnswers('s', {
    'a': [1],
    'b': [4],
  });

  test('adds the items', () {
    expect(const Scale('x', ['a', 'b']).score(answers)?.value, 5);
  });

  test('takes the mean of the items', () {
    const scale = Scale('x', ['a', 'b'], method: ScaleMethod.mean);
    expect(scale.score(answers)?.value, 2.5);
  });

  test('reverses items before combining them', () {
    const scale = Scale('x', ['a', 'b'], reversedItems: {'a'}, reverseFrom: 6);
    expect(scale.score(answers)?.value, 9);
  });

  test('adds the offset before multiplying', () {
    const scale = Scale('x', ['a', 'b'], offset: -1, multiplier: 10);
    expect(scale.score(answers)?.value, 40);
  });

  test('has no score if an item is not answered', () {
    expect(const Scale('x', ['a', 'c']).score(answers), isNull);
  });

  test('a band starts at its lowest score', () {
    const bands = [ScoreBand('low', min: 0), ScoreBand('high', min: 5)];
    expect(ScoreBand.find(bands, 4)?.id, 'low');
    expect(ScoreBand.find(bands, 5)?.id, 'high');
    expect(ScoreBand.find(bands, -1), isNull);
    expect(ScoreBand.find(const [], 5), isNull);
  });

  test('scores can be stored as JSON', () {
    const score = SurveyScore('s', {
      'total': ScaleScore(5, band: 'high'),
      'part': ScaleScore(2),
    });
    expect(score.toJson(), {
      'survey': 's',
      'scales': {
        'total': {'value': 5, 'band': 'high'},
        'part': {'value': 2},
      },
    });
  });
}
