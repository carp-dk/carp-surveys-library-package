# Contributing

Thank you for helping! New surveys, translations, corrections and code are all
welcome. By contributing, you agree that your code is under the
[MIT licence](LICENSE).

- **A new survey:** follow [adding a survey](doc/adding-a-survey.md). Check first
  that its [terms of use](doc/licensing.md) allow it.
- **A translation:** follow [translations](doc/translations.md). You do not need to
  know Dart.
- **A mistake or an idea:** open an
  [issue](https://github.com/carp-dk/carp_surveys_library_package/issues).

## Setup

```bash
flutter pub get
```

The [example app](example/) shows every survey.

## Where things are

```text
assets/translations/<survey id>/   The texts, one JSON file per language
doc/                              Guides, and a generated page per survey
example/                           An app with all surveys
lib/src/
  catalog/                         The list of surveys, and searching it
  localization/                    Loading the texts
  model/                           What a survey is and what we know about it
  scoring/                         From answers to scores
  steps/                           Creating questions with the right ids and texts
  surveys/<category>/              One file per survey
test/                              The same folders as lib/src
tool/                              Scripts for development and CI
```

## Rules

- **At most 200 lines per file**, in code, tests and documentation. Split a file by
  topic when it gets longer.
- **Ids and answer values never change** once released. They are in the data of
  running studies.
- **Texts are only in the JSON files**, never in Dart code.
- **The wording of an instrument is not ours to improve.** Copy it from the published
  form, and list any difference under `adaptations`.
- **Only add what has a source.** That goes for wording, scoring and cut-offs.

## Checks

CI runs these on every pull request:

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

The pages in `doc/surveys/`, `doc/references.md` and `SURVEY_LICENSES.md` are
generated. Update them after changing a survey:

```bash
flutter test --update-goldens test/doc
```

## Pull requests

1. Create a branch from `main`, such as `feat/phq15` or `fix/who5-danish`.
2. Make the change and add a line to `CHANGELOG.md`.
3. Open a pull request and fill in the checklist.

## Releases

A merged pull request with a new `version` in `pubspec.yaml` is released
automatically:

1. **CI** checks the commit on `main`, including that the version has a section in
   `CHANGELOG.md`.
2. **Release** tags the commit with `v<version>` and starts the next step.
3. **Publish** publishes the package on pub.dev and creates a GitHub release.

If publishing fails, run the Publish workflow again on the tag from the Actions tab.

### One-time setup

- Publish the first version by hand with `flutter pub publish`. pub.dev only accepts
  automated publishing for packages which already exist.
- On pub.dev, under Admin, enable publishing from GitHub Actions for this repository,
  with the tag pattern `v{{version}}` and the environment `pub.dev`.
- On GitHub, create the environment `pub.dev`. Add reviewers to approve releases.
