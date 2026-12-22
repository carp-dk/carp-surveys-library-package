# Categories

A survey can be relevant to several topics, but a file can only be in one folder. So
every survey has:

- **one home category**, which decides its folder, and
- **any number of shared categories**, which are listed in its metadata.

For example, DASS-21 measures depression, anxiety and stress. Its home is
`mental_health`, and it shares `stress`:

```dart
category: SurveyCategory.mentalHealth,
sharedCategories: {SurveyCategory.stress},
```

Its code is in `lib/src/surveys/mental_health/`, its texts are in
`assets/lang/mental_health/dass21/`, and it shows up in both categories:

```dart
CarpSurveys.catalog.inCategory(SurveyCategory.stress);
// daily_stress, dass21, k6 - surveys which are at home here come first

CarpSurveys.catalog.inCategory(SurveyCategory.stress, includeShared: false);
// daily_stress
```

## The categories

| Category | Folder | For surveys about |
| --- | --- | --- |
| `wellbeing` | `wellbeing` | Well-being, life satisfaction, quality of life |
| `mentalHealth` | `mental_health` | Depression, anxiety, psychological distress |
| `personality` | `personality` | Stable traits, how people see themselves |
| `sleep` | `sleep` | Sleep quality and duration |
| `stress` | `stress` | Perceived stress |
| `lifestyle` | `lifestyle` | Physical activity, alcohol, smoking, food |
| `physicalHealth` | `physical_health` | Pain, bodily symptoms, medical events |
| `usability` | `usability` | Usability of a system, workload of a task |
| `background` | `background` | Who the participant is |

## Choosing categories

1. **Home:** what does the survey measure? Use the topic of its main score, not the
   study you need it for.
2. **Shared:** would somebody who browses that category want to find it? Add a category
   if the survey has a scale or a question about it.
3. Most surveys need no more than two shared categories.

The home category can change without breaking anything: move the file and the folder with the
translations, and change the metadata and `pubspec.yaml`. Ids and data stay the same.

## Adding a category

Only add one if a new survey does not fit anywhere. Prefer a category which will get
more surveys later.

1. Add a value to [`SurveyCategory`](../lib/src/model/survey_category.dart).
2. Create the folders `lib/src/surveys/<category id>/` and `assets/lang/<category id>/`.
3. Add it to the table above and to the one in the main [README](../README.md).

Tests check that every survey and its translations are in the folder of the home category.
