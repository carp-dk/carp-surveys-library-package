# CARP Surveys Library

<p>
  <a href="https://carp.dk"><img align="right" width="166" height="70" src="images/carp-x-dtu-logo.svg" alt="CARP x DTU"></a>
  <a href="https://pub.dev/packages/carp_surveys_library_package"><img src="https://img.shields.io/pub/v/carp_surveys_library_package?logo=dart&amp;logoColor=white&amp;label=pub&amp;color=0175C2" alt="pub version"></a>
  <a href="https://pub.dev/packages/carp_surveys_library_package/score"><img src="https://img.shields.io/pub/points/carp_surveys_library_package" alt="pub points"></a>
  <a href="https://pub.dev/packages/carp_surveys_library_package/score"><img src="https://img.shields.io/pub/likes/carp_surveys_library_package" alt="pub likes"></a>
  <a href="https://pub.dev/packages/carp_surveys_library_package"><img src="https://img.shields.io/badge/platform-android%20%7C%20ios-lightgrey" alt="Android and iOS"></a>
  <br>
  <a href="https://github.com/carp-dk/carp-surveys-library-package/actions/workflows/ci.yml"><img src="https://github.com/carp-dk/carp-surveys-library-package/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="https://github.com/carp-dk/carp-surveys-library-package"><img src="https://img.shields.io/github/stars/carp-dk/carp-surveys-library-package?logo=github" alt="GitHub stars"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/carp-dk/carp-surveys-library-package?color=blue" alt="License: MIT"></a>
  <br clear="right">
</p>

CARP Surveys Library is a [Flutter](https://flutter.dev) package with pre-made surveys for
[Research Package](https://pub.dev/packages/research_package), made by the [Copenhagen Research
Platform (CARP)](https://carp.dk/) at the [Technical University of Denmark
(DTU)](https://www.dtu.dk/).

Use WHO-5, PHQ-9, GAD-7 and 17 other surveys in your study.

Every survey comes with:

- **the questions**, with the wording and answer values of the published form,
- **translations**, each marked as official, used in a study, or a draft. The texts of
  your app or study come first, and the library fills in the rest,
- **scoring**, if the instrument has scores,
- **its source**: references, terms of use, and how the app version differs from
  the paper form.

> [!IMPORTANT]
> The code is under the MIT licence, but the questionnaires have their own terms.
> **WHO-5 and AUDIT are for non-commercial use only.** See
> [SURVEY_LICENSES.md](SURVEY_LICENSES.md).

## Surveys

| Category | Surveys |
| --- | --- |
| Well-being and quality of life | WHO-5, SWLS, HRQOL-4 |
| Mental health | PHQ-9, PHQ-4, GAD-7, DASS-21, K6 |
| Personality and self-image | BFI-10, Rosenberg Self-Esteem Scale |
| Sleep | Daily sleep |
| Stress | Daily stress |
| Lifestyle and health behaviour | AUDIT, IPAQ short form |
| Physical health and symptoms | PEG, daily symptoms, cardiovascular event |
| Usability and workload | SUS, NASA-TLX |
| Background information | Demographics |

The [list of surveys](doc/surveys/README.md) has the languages and a page about
each survey.

## Getting started

Add the package:

```yaml
dependencies:
  carp_surveys_library_package: ^0.1.0
  research_package: ^4.0.2 # 2.4 and newer work
```

Load the texts, together with the ones of your app:

```dart
MaterialApp(
  localizationsDelegates: [
    RPLocalizationsDelegate(loaders: [
      const SurveyLocalizationLoader(
        // Your own loaders, such as the one which downloads the translations
        // of a study. Their texts win over the ones of the library.
        appLoaders: [AssetLocalizationLoader()],
      ),
    ]),
    ...GlobalMaterialLocalizations.delegates,
  ],
);
```

Show a survey and calculate its score:

```dart
const survey = CarpSurveys.who5;

RPUITask(
  task: survey.createTask(),
  onSubmit: (result) {
    final score = survey.score(result);
    print(score?.total); // 0 to 100
    print(score?.band); // poor or adequate
  },
);
```

Find surveys by category or language:

```dart
CarpSurveys.catalog.inCategory(SurveyCategory.mentalHealth);
CarpSurveys.catalog.availableIn('da');
CarpSurveys.catalog.byId('phq9');
```

The documentation shows how to use them in a [CARP study protocol](https://docs.carp.dk/docs/flutter-plugins/surveys-library/study-protocols),
create the [translation files a study uploads](https://docs.carp.dk/docs/flutter-plugins/surveys-library/study-translations), and
[add a survey of your own](https://docs.carp.dk/docs/flutter-plugins/surveys-library/custom-surveys).

## Before you use a survey in a study

- **Find its terms of use.**
- **Plan for alarming answers.** PHQ-9 asks about thoughts of self-harm. The app
  stores the answer but does not alert anyone.
- **Check the language status.** Only `official` translations were published by the
  owner of the instrument.
- **Scores are not a diagnosis.** They are meant for researchers.

## Documentation

The guides are on **[docs.carp.dk](https://docs.carp.dk/docs/flutter-plugins/surveys-library)**:

| | |
| --- | --- |
| **Start here** | [Overview](https://docs.carp.dk/docs/flutter-plugins/surveys-library) · [Installation](https://docs.carp.dk/docs/flutter-plugins/surveys-library/installation) · [Quickstart](https://docs.carp.dk/docs/flutter-plugins/surveys-library/quickstart) |
| **Surveys** | [Surveys and categories](https://docs.carp.dk/docs/flutter-plugins/surveys-library/surveys) · [Results and scores](https://docs.carp.dk/docs/flutter-plugins/surveys-library/scores) · [Custom surveys](https://docs.carp.dk/docs/flutter-plugins/surveys-library/custom-surveys) · [Images, video and sound](https://docs.carp.dk/docs/flutter-plugins/surveys-library/media) |
| **Translations and studies** | [Localization](https://docs.carp.dk/docs/flutter-plugins/surveys-library/localization) · [Study protocols](https://docs.carp.dk/docs/flutter-plugins/surveys-library/study-protocols) · [Study translations](https://docs.carp.dk/docs/flutter-plugins/surveys-library/study-translations) · [Moving to the library](https://docs.carp.dk/docs/flutter-plugins/surveys-library/migration) |
| **Terms and sources** | [Licensing](https://docs.carp.dk/docs/flutter-plugins/surveys-library/licensing) · [References](https://docs.carp.dk/docs/flutter-plugins/surveys-library/references) |
| **Contributing** | [Adding a survey](https://docs.carp.dk/docs/flutter-plugins/surveys-library/contributing/adding-a-survey) · [Adding a translation](https://docs.carp.dk/docs/flutter-plugins/surveys-library/contributing/adding-a-translation) · [Releasing](https://docs.carp.dk/docs/flutter-plugins/surveys-library/contributing/releasing) · [Setup and checks](CONTRIBUTING.md) |

This repository has a [page about each survey](doc/surveys/README.md), which is generated from
the code.

## Licence

The code has the [MIT licence](LICENSE), © Copenhagen Research Platform (CARP) at the Technical University of Denmark (DTU).
The questionnaires have [their own terms](SURVEY_LICENSES.md).
