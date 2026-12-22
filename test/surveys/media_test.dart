import 'dart:io';

import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/files.dart';

/// Every app which uses this package contains all of its files, also the ones
/// of surveys it does not use. Put larger files on a server.
const _maxBytes = 500 * 1024;

/// Checks that media files, metadata and `pubspec.yaml` agree.
void main() {
  final folders = {
    for (final survey in CarpSurveys.all)
      if (survey.metadata.media.any((media) => !media.isOnline)) survey.id,
  };

  test('every folder with media belongs to a survey', () {
    final root = Directory(mediaFolder);
    final found = [
      if (root.existsSync())
        for (final folder in root.listSync()) folder.path.split('/').last,
    ];
    expect(found, unorderedEquals(folders));
  });

  test('pubspec.yaml lists every folder', () {
    final listed = RegExp(
      '- $mediaFolder/(.+)/',
    ).allMatches(File('pubspec.yaml').readAsStringSync());
    expect(listed.map((match) => match.group(1)), unorderedEquals(folders));
  });

  for (final survey in CarpSurveys.all) {
    final media = survey.metadata.media;

    test('${survey.id} declares the media it uses, with credits', () {
      expect(mediaIn(survey.createTask()), {
        for (final item in media) survey.mediaFile(item.file),
      });
      for (final item in media) {
        expect(item.credit.trim(), isNotEmpty, reason: item.file);
      }
    });

    if (!folders.contains(survey.id)) continue;
    test('${survey.id} has exactly the declared files, and they are small', () {
      final files = Directory(
        '$mediaFolder/${survey.id}',
      ).listSync().whereType<File>();
      expect(
        files.map((file) => file.uri.pathSegments.last),
        unorderedEquals([
          for (final item in media)
            if (!item.isOnline) item.file,
        ]),
      );
      for (final file in files) {
        expect(file.lengthSync(), lessThan(_maxBytes), reason: file.path);
      }
    });
  }
}
