# Contributing

Thank you for helping! New surveys, translations, corrections and code are all
welcome. By contributing, you agree that your code is under the
[MIT licence](LICENSE).

- **A new survey:** follow [adding a survey](https://docs.carp.dk/docs/flutter-plugins/surveys-library/contributing/adding-a-survey). Check first
  that its [terms of use](https://docs.carp.dk/docs/flutter-plugins/surveys-library/licensing) allow it.
- **A translation:** follow [adding a translation](https://docs.carp.dk/docs/flutter-plugins/surveys-library/contributing/adding-a-translation). You do not need to
  know Dart.
- **A mistake or an idea:** open an
  [issue](https://github.com/carp-dk/carp-surveys-library-package/issues).

## Setup

```bash
flutter pub get
```

The [example app](example/) shows every survey.

## Where things are

```text
assets/lang/<category>/<id>/       The texts of a survey, one JSON file per language
assets/lang/common/                The texts all surveys share
assets/media/<survey id>/          Images and video, if a survey has any
doc/surveys/                       A generated page per survey
example/                           An app with all surveys
images/                            The logo in the README
lib/src/
  catalog/                         The list of surveys, and searching it
  localization/                    Combining the texts of apps and the library
  model/                           What a survey is and what we know about it
  scoring/                         From answers to scores
  steps/                           Creating questions with the right ids and texts
  surveys/<category>/              One file per survey
test/                              The same folders as lib/src
tool/                              Scripts for development and CI
```

## Rules

- **At most 200 lines per file**, in code, tests and documentation. Split a file by
  topic when it gets longer. Translation files can be longer if a survey needs it.
- **Ids and answer values never change** once released. They are in the data of
  running studies.
- **Texts are only in the JSON files**, never in Dart code.
- **The wording of an instrument is not ours to improve.** Copy it from the published
  form, and list any difference under `adaptations`.
- **Only add what has a source.** That goes for wording, scoring and cut-offs.

## Checks

CI runs these on every pull request. It also runs the tests with the oldest
Research Package in `pubspec.yaml`, which some CARP apps still use.

```bash
dart format .
```

```bash
dart run tool/check_file_length.dart
```

```bash
flutter analyze lib test tool
```

```bash
flutter test
```

The pages in `doc/surveys/` and `SURVEY_LICENSES.md` are generated. Update them
after changing a survey:

```bash
flutter test --update-goldens test/doc
```

The guides are on [docs.carp.dk](https://docs.carp.dk/docs/flutter-plugins/surveys-library).
Change them in [`carp-docs-fumadocs`](https://github.com/carp-dk/carp-docs-fumadocs), in
`content/docs/flutter-plugins/surveys-library`.

## Pull requests

1. Create a branch from `main`, such as `feat/phq15` or `fix/who5-danish`.
2. Make the change and describe it in [the changelog](https://docs.carp.dk/docs/flutter-plugins/surveys-library/contributing/releasing#write-the-changelog).
3. Open a pull request and fill in the checklist.

## Releases

A merged pull request with a new `version` in `pubspec.yaml` is released
automatically:

1. **CI** checks the commit on `main`, including that the version has a section in
   `CHANGELOG.md`.
2. **Release** tags the commit with `v<version>` and starts the next step.
3. **Publish** publishes the package on pub.dev and creates a GitHub release with the
   text from `CHANGELOG.md`.

[Releasing](https://docs.carp.dk/docs/flutter-plugins/surveys-library/contributing/releasing) has the steps for a new version, what to do if one fails, and
the one-time setup on pub.dev and GitHub.
