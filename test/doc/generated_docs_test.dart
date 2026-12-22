import 'dart:io';

import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter_test/flutter_test.dart';

import 'render_overviews.dart';
import 'render_survey_page.dart';

/// Keeps the documentation of the surveys the same as the code.
///
/// Run `flutter test --update-goldens test/doc` after changing a survey.
void main() {
  final pages = {
    'SURVEY_LICENSES.md': renderLicenses(CarpSurveys.catalog),
    'doc/references.md': renderReferences(CarpSurveys.catalog),
    'doc/surveys/README.md': renderCatalog(CarpSurveys.catalog),
    for (final survey in CarpSurveys.all)
      'doc/surveys/${survey.id}.md': renderSurveyPage(survey),
  };

  pages.forEach((path, content) {
    test('$path is up to date', () {
      final file = File(path);
      if (autoUpdateGoldenFiles) file.writeAsStringSync(content);
      expect(
        file.existsSync() ? file.readAsStringSync() : null,
        content,
        reason: 'Run: flutter test --update-goldens test/doc',
      );
    });
  });

  test('every page belongs to a survey', () {
    final files = Directory('doc/surveys').listSync().map((file) => file.path);
    expect(pages.keys, containsAll(files));
  });
}
