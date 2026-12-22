import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/release_notes.dart';

/// Checks that `CHANGELOG.md` has the format of https://keepachangelog.com, as
/// the text of every GitHub release comes from it.
void main() {
  final changelog = File('CHANGELOG.md').readAsStringSync();
  final lines = changelog.split('\n');
  final headings = lines.where((line) => line.startsWith('## ')).toList();
  final released = [
    for (final heading in headings.skip(1))
      RegExp(
        r'^## \[(\d+\.\d+\.\d+\S*)\] - (\d{4}-\d{2}-\d{2})( \[YANKED\])?$',
      ).firstMatch(heading),
  ];

  test('has the version in pubspec.yaml, with a text', () {
    final version = RegExp(
      r'^version: (\S+)$',
      multiLine: true,
    ).firstMatch(File('pubspec.yaml').readAsStringSync())!.group(1)!;
    expect(releaseNotes(changelog, version), isNotNull);
  });

  test('starts with unreleased changes, then versions with a date', () {
    expect(headings.first, '## [Unreleased]');
    expect(released, everyElement(isNotNull));
    final dates = [for (final match in released) match!.group(2)!];
    expect(dates, [...dates]..sort((a, b) => b.compareTo(a)));
  });

  test('only has the types of changes of the format', () {
    expect(
      lines.where((line) => line.startsWith('### ')),
      everyElement(
        isIn([
          for (final type in [
            'Added',
            'Changed',
            'Deprecated',
            'Removed',
            'Fixed',
            'Security',
          ])
            '### $type',
        ]),
      ),
    );
  });

  test('has every entry on one line', () {
    // GitHub shows every line break in the text of a release.
    for (final (index, line) in lines.indexed.skip(1)) {
      final startsNew = RegExp(r'^( *- |\[|$)').hasMatch(line);
      expect(startsNew || lines[index - 1].isEmpty, isTrue, reason: line);
    }
  });

  test('links to every version', () {
    final versions = [for (final match in released) match!.group(1)!];
    expect(changelog, contains('/compare/v${versions.first}...HEAD\n'));
    for (final version in ['Unreleased', ...versions]) {
      expect(changelog, contains('\n[$version]: https://'));
    }
  });

  group('releaseNotes', () {
    const example = '''
# Changelog

## [Unreleased]

## [1.1.0] - 2026-02-01

### Fixed

- A mistake.

## [1.0.0] - 2026-01-01

### Added

- Everything.

[1.0.0]: https://example.org
''';

    test('has the text of one version, without the links', () {
      expect(releaseNotes(example, '1.1.0'), '### Fixed\n\n- A mistake.');
      expect(releaseNotes(example, '1.0.0'), '### Added\n\n- Everything.');
    });

    test('is null for versions without a text', () {
      expect(releaseNotes(example, '1.0'), isNull);
      expect(releaseNotes(example, 'Unreleased'), isNull);
      expect(releaseNotes('## [1.0.0] - 2026-01-01\n', '1.0.0'), isNull);
    });
  });
}
