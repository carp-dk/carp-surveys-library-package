# CARP Surveys Library

Ready-made surveys for [Research Package](https://pub.dev/packages/research_package)
and the [CARP](https://carp.dk) platform. Use WHO-5, PHQ-9, GAD-7 and 17 other
surveys in your study without typing them in again.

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

[Using the surveys](doc/using-surveys.md) shows how to put them in a CARP study
protocol, or add a survey of your own. [Translations in apps and
studies](doc/study-translations.md) shows how to create the translation files a study
uploads.

## Before you use a survey in a study

- **Read its page.** It lists the terms of use and the differences from the
  published form.
- **Plan for alarming answers.** PHQ-9 asks about thoughts of self-harm. The app
  stores the answer but does not alert anyone.
- **Check the language status.** Only `official` translations were published by the
  owner of the instrument.
- **Scores are not a diagnosis.** They are meant for researchers.

## Documentation

| | |
| --- | --- |
| [Using the surveys](doc/using-surveys.md) | In an app, a protocol or a CARP study |
| [Translations in apps and studies](doc/study-translations.md) | Which text is shown, and what to upload |
| [Moving to the library](doc/migration.md) | From surveys copied between studies |
| [Categories](doc/categories.md) | How surveys are grouped |
| [Translations](doc/translations.md) | How to add or improve a language |
| [Adding a survey](doc/adding-a-survey.md) | Step by step |
| [Images, video and sound](doc/media.md) | How to use them in a survey |
| [Licensing](doc/licensing.md) | What can be included, and what is left out |
| [References](doc/references.md) | Where the surveys come from |
| [Contributing](CONTRIBUTING.md) | Setup and checks |
| [Releasing](doc/releasing.md) | New versions, and the setup of pub.dev and GitHub |

## Licence

The code has the [MIT licence](LICENSE), © Technical University of Denmark (DTU).
The questionnaires have [their own terms](SURVEY_LICENSES.md).
