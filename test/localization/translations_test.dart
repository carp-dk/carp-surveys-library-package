import 'dart:io';

import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/files.dart';

/// Checks that translation files, metadata and `pubspec.yaml` agree.
void main() {
  final folders = {
    'common': SurveyLocalizationLoader.commonLanguages,
    for (final survey in CarpSurveys.all)
      survey.id: {
        for (final translation in survey.metadata.translations)
          translation.languageCode,
      },
  };

  test('every folder with translations belongs to a survey', () {
    final found = Directory(
      translationsFolder,
    ).listSync().map((folder) => folder.path.split('/').last);
    expect(found.toSet(), folders.keys.toSet());
  });

  test('pubspec.yaml lists every folder', () {
    final listed = RegExp(
      '- $translationsFolder/(.+)/',
    ).allMatches(File('pubspec.yaml').readAsStringSync());
    expect(
      listed.map((match) => match.group(1)),
      unorderedEquals(folders.keys),
    );
  });

  folders.forEach((folder, languages) {
    group(folder, () {
      test('has a file for each language in the metadata', () {
        expect(languages, contains(SurveyLocalizationLoader.fallbackLanguage));
        expect(languagesIn(folder), languages);
      });

      for (final language in languages) {
        test('$language has the same keys as English, all with a text', () {
          final texts = textsIn(folder, language);
          expect(texts.keys, unorderedEquals(textsIn(folder, 'en').keys));
          expect(texts.values, everyElement(isNot(matches(r'^\s*$'))));
          expect(texts.values, everyElement(matches(r'^\S[\s\S]*\S$|^\S$')));
        });
      }
    });
  });

  test('a translation which is not by CARP says where it comes from', () {
    for (final survey in CarpSurveys.all) {
      for (final translation in survey.metadata.translations) {
        final needsSource =
            translation.status == TranslationStatus.official ||
            translation.status == TranslationStatus.community;
        if (needsSource) {
          expect(translation.source, isNotNull, reason: '$survey');
        }
      }
    }
  });
}
