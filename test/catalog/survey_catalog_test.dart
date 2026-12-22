import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const catalog = CarpSurveys.catalog;

  test('has unique ids', () {
    final ids = catalog.surveys.map((survey) => survey.id);
    expect(ids.toSet(), hasLength(ids.length));
  });

  test('finds a survey by id', () {
    expect(catalog.byId('who5'), CarpSurveys.who5);
    expect(catalog.byId('unknown'), isNull);
  });

  test('lists every survey in its home category exactly once', () {
    final surveys = [
      for (final category in catalog.categories)
        ...catalog.inCategory(category, includeShared: false),
    ];
    expect(surveys, unorderedEquals(catalog.surveys));
  });

  test('lists shared surveys after the ones at home in a category', () {
    expect(catalog.inCategory(SurveyCategory.stress), [
      CarpSurveys.dailyStress,
      CarpSurveys.dass21,
      CarpSurveys.k6,
    ]);
    expect(catalog.inCategory(SurveyCategory.stress, includeShared: false), [
      CarpSurveys.dailyStress,
    ]);
  });

  test('leaves out categories without surveys', () {
    const small = SurveyCatalog([CarpSurveys.sus]);
    expect(small.categories, [SurveyCategory.usability]);
  });

  test('finds the surveys in a language, without drafts unless asked', () {
    final danish = catalog.availableIn('da');
    expect(danish, contains(CarpSurveys.who5));
    expect(danish, isNot(contains(CarpSurveys.dailySymptoms)));
    expect(
      catalog.availableIn('da', includeDrafts: true),
      contains(CarpSurveys.dailySymptoms),
    );
    expect(catalog.availableIn('en'), catalog.surveys);
  });
}
