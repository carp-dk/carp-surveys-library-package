import 'dart:convert';
import 'dart:io';

/// Prints the section of a version in `CHANGELOG.md`, for its GitHub release.
///
/// Run it from the root of the repository. It does not need `pub get`:
///
///     dart tool/release_notes.dart 0.1.0
void main(List<String> arguments) {
  final version = arguments.single;
  final notes = releaseNotes(File('CHANGELOG.md').readAsStringSync(), version);
  if (notes == null) {
    stderr.writeln('CHANGELOG.md has no section "## [$version] - <date>".');
    exitCode = 1;
  } else {
    stdout.writeln(notes);
  }
}

/// The text about [version] in a [changelog] in the format of
/// https://keepachangelog.com, or `null` if there is none.
String? releaseNotes(String changelog, String version) {
  final notes = LineSplitter.split(changelog)
      .skipWhile((line) => !line.startsWith('## [$version] - '))
      .skip(1)
      .takeWhile((line) => !line.startsWith('## ') && !_link.hasMatch(line))
      .join('\n')
      .trim();
  return notes.isEmpty ? null : notes;
}

/// The address of a version, at the end of the file.
final _link = RegExp(r'^\[[^\]]+\]: ');
