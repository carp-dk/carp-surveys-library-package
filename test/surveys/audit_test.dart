import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/results.dart';

void main() {
  SurveyScore score(Map<String, Object> answers) =>
      CarpSurveys.audit.score(resultOf(CarpSurveys.audit, answers))!;

  const drinker = {
    '1': 3, '2': 1, '3': 2, '4': 0, '5': 1, //
    '6': 0, '7': 1, '8': 0, '9': 0, '10': 2,
  };

  test('adds all questions, and the first three as AUDIT-C', () {
    final result = score(drinker);
    expect(result.total, 10);
    expect(result.band, 'zone_2');
    expect(result[AuditScorer.consumptionScale]?.value, 6);
  });

  test('counts the skipped questions of a non-drinker as zero', () {
    final result = score({'1': 0, '9': 4, '10': 0});
    expect(result.total, 4);
    expect(result.band, 'zone_1_low_risk');
    expect(result[AuditScorer.consumptionScale]?.value, 0);
  });

  test('has no total if a drinker leaves a question open', () {
    final result = score({...drinker}..remove('5'));
    expect(result.total, isNull);
    expect(result[AuditScorer.consumptionScale]?.value, 6);
  });
}
