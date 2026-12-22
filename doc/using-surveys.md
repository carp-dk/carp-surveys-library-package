# Using the surveys

The [README](../README.md) shows how to add the package and show a survey. This page
covers the rest.

## In a CARP study protocol

With [`carp_survey_package`](https://pub.dev/packages/carp_survey_package), a survey
becomes an app task. This function works for all of them:

```dart
RPAppTask surveyTask(Survey survey, {String? name}) => RPAppTask(
  name: name ?? survey.id,
  type: AppTask.SURVEY_TYPE,
  title: survey.title,
  description: survey.description,
  minutesToComplete: survey.minutesToComplete,
  expire: survey.expire,
  notification: true,
  rpTask: survey.createTask(),
);
```

```dart
protocol.addTaskControl(
  RecurrentScheduledTrigger(
    type: RecurrentType.weekly,
    dayOfWeek: DateTime.monday,
    time: const TimeOfDay(hour: 9),
  ),
  surveyTask(CarpSurveys.who5),
  phone,
);
```

- Every task in a protocol needs its own name. Give one yourself if you use the same survey
  twice.
- Register the survey package before you load a protocol from JSON:
  `SamplingPackageRegistry().register(SurveySamplingPackage())`.
- `survey.metadata.recallPeriod` is the period the questions are about. If you ask more
  often than that, the answers overlap.

This package does not depend on `carp_survey_package`, so that apps without sensing do not
have to include it.

A protocol only has the translation keys. [Translations in apps and
studies](study-translations.md) shows how to add the texts to the files you upload, and how to
change a text.

## Changing a task

`createTask()` returns a new task every time, so you can change it:

```dart
final task = CarpSurveys.phq9.createTask();
task.steps.removeWhere((step) => step.identifier == 'phq9_difficulty');
```

## Results

The result of a question is stored under its step id, which is the survey id and the item:
`who5_1`, or `daily_sleep_quality`. Results have the value and the translated text of an
answer. Use the value in your analysis, as it is the same in every language.

`SurveyAnswers` reads the values from a result, also from one which was stored as JSON:

```dart
final answers = SurveyAnswers.fromResult(result, surveyId: 'daily_sleep');
answers['quality']; // 0 to 4, or null if not answered
```

## Scores

```dart
final score = CarpSurveys.dass21.score(result);
score?['depression']?.value; // 28
score?['depression']?.band; // extremely_severe
score?.toJson(); // to upload with the answers
```

- `total` is `null` for surveys with separate scales only, such as DASS-21 and BFI-10.
- A scale is left out if one of its questions is not answered. Missing answers are never
  guessed.
- Bands come from the publication of the instrument. They are not a diagnosis.
- The [page of each survey](surveys/README.md) lists its scales and bands.

## Your own surveys

Surveys in your app can use the same system, for example because
[their licence](licensing.md) does not allow sharing them here. Extend `Survey` as in
[adding a survey](adding-a-survey.md). Put the texts in the translation files of your app, with
keys such as `survey.<id>.title`, and say where these are:

```dart
@override
String get translationsPath => 'assets/lang';
```

It can also have [images and video](media.md).

Then add it to a catalogue and to the loader:

```dart
const catalog = SurveyCatalog([...CarpSurveys.all, SleepinessSurvey()]);

SurveyLocalizationLoader(surveys: catalog.surveys, appLoaders: [...]);
```
