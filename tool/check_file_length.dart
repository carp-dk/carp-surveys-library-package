import 'dart:io';

/// The most lines a file in this repository can have.
const maxLines = 200;

/// Files which are not written by hand.
final _ignoredFiles = RegExp(r'(\.lock|\.iml|\.svg|\.png|\.DS_Store)$');

/// Folders with files which are not written by hand, or can be longer.
const _ignoredFolders = {
  '.dart_tool',
  '.git',
  '.idea',
  'build',
  'coverage',
  // The platform folders of the example app, see its README.
  'android',
  'ios',
  'linux',
  'macos',
  'web',
  'windows',
  // The translations, as a long questionnaire cannot be split.
  'lang',
};

/// Fails if a file has more than [maxLines] lines.
///
/// Run it from the root of the repository:
///
///     dart run tool/check_file_length.dart
void main() {
  final tooLong = <String>[];
  var checked = 0;
  for (final file in _filesIn(Directory.current)) {
    final lines = file.readAsLinesSync().length;
    checked++;
    if (lines > maxLines) tooLong.add('${file.path} has $lines lines');
  }

  if (tooLong.isEmpty) {
    stdout.writeln('All $checked files have at most $maxLines lines.');
  } else {
    stderr.writeln('Split these files, the limit is $maxLines lines:');
    tooLong.forEach(stderr.writeln);
    exitCode = 1;
  }
}

Iterable<File> _filesIn(Directory directory) sync* {
  for (final entry in directory.listSync(followLinks: false)) {
    final name = entry.uri.pathSegments.lastWhere((part) => part.isNotEmpty);
    if (entry is Directory && !_ignoredFolders.contains(name)) {
      yield* _filesIn(entry);
    } else if (entry is File && !_ignoredFiles.hasMatch(name)) {
      yield entry;
    }
  }
}
