import 'dart:io';

import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/files.dart';

/// Checks that the translation files, the metadata and `pubspec.yaml` agree, and
/// that the files have the format of the ones CARP studies upload.
void main() {
  final languages = {
    'common': SurveyLocalizationLoader.commonLanguages,
    for (final survey in CarpSurveys.all)
      survey.id: {
        for (final translation in survey.metadata.translations)
          translation.languageCode,
      },
  };

  test('every file is in the folder of a survey, in its home category', () {
    final files = Directory(
      translationsFolder,
    ).listSync(recursive: true).whereType<File>();
    expect({
      for (final file in files) file.parent.path,
    }, translationFolders.values.toSet());
  });

  test('pubspec.yaml lists every folder', () {
    final listed = RegExp(
      '- ($translationsFolder/.+)/',
    ).allMatches(File('pubspec.yaml').readAsStringSync());
    expect(
      listed.map((match) => match.group(1)),
      unorderedEquals(translationFolders.values),
    );
  });

  languages.forEach((id, languages) {
    group(id, () {
      test('has a file for each language in the metadata', () {
        expect(languages, contains(SurveyLocalizationLoader.fallbackLanguage));
        expect(languagesOf(id), languages);
      });

      for (final language in languages) {
        final texts = textsOf(id, language);

        test('$language is a flat list with the full keys', () {
          // Studies check the keys which look like this before they create the
          // files to upload.
          final key = RegExp('^survey\\.$id\\.[A-Za-z0-9_.-]+\$');
          expect(texts.keys, everyElement(matches(key)));
          expect(texts.values, everyElement(isA<String>()));
        });

        test('$language has every key once', () {
          // Reading JSON silently drops all but the last of the same keys.
          final keys = RegExp(
            r'^  "([^"]+)": ".*",?$',
            multiLine: true,
          ).allMatches(translationFile(id, language));
          expect(keys.map((match) => match.group(1)), texts.keys);
        });

        test('$language has the same keys as English, all with a text', () {
          expect(texts.keys, unorderedEquals(textsOf(id, 'en').keys));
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
