# Adding a survey

## 1. Check that it can be included

Find the terms of use on the website or in the publication of the owner. They have to allow
sharing the questionnaire in an open source app. See [licensing](licensing.md) for how to
decide, and for surveys which were already turned down.

If the terms are not clear, ask the owner and keep the answer. If they do not allow it, add
the survey [to your own app](using-surveys.md#your-own-surveys) instead.

## 2. Choose an id and a category

- **Id:** short, lowercase, with underscores, such as `phq15`. It becomes part of the
  collected data, so it can never change.
- **Category:** see [categories](categories.md).

## 3. Write the texts

Create `assets/lang/<category>/<id>/en.json`, with the exact wording of the published form.
The keys start with `survey.<id>.`, see [translations](translations.md#a-translation-file).

Add the folder to `assets` in `pubspec.yaml`. Flutter does not include subfolders by itself.

## 4. Write the survey

Create `lib/src/surveys/<category>/<id>_survey.dart`:

```dart
/// The Example Scale (EX-2).
///
/// Two statements about examples, giving a score from 0 to 6.
final class Ex2Survey extends Survey {
  /// Creates the survey.
  const Ex2Survey();

  static const _items = ['1', '2'];

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'ex2',
    name: 'Example Scale (EX-2)',
    category: SurveyCategory.wellbeing,
    minutesToComplete: 1,
    expire: Duration(days: 1),
    recallPeriod: Duration(days: 7),
    license: SurveyLicense(
      name: 'Public domain',
      attribution: 'Jane Doe',
      commercialUse: CommercialUse.allowed,
      url: 'https://example.org/terms',
    ),
    references: [
      SurveyReference('Doe J. The Example Scale. 2020.', doi: '10.1000/1'),
    ],
    adaptations: ['One statement per page.'],
  );

  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale.total(_items, bands: [
      ScoreBand('low', min: 0),
      ScoreBand('high', min: 4),
    ]),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    for (final item in _items) steps.singleChoice(item, [0, 1, 2, 3]),
  ]);
}
```

`steps` creates questions with the right ids and texts:

| Method | For |
| --- | --- |
| `singleChoice`, `multipleChoice` | Answers from a list. Use the values of the published form |
| `question` | Any other answer format, such as a number, text or slider |
| `imageChoice` | Pictures as answers |
| `explanation` | A page between questions, with text and an image, video or sound |
| `task` | The whole survey, with a first and a last page |
| `branchingTask` | The same, where some answers skip questions |

Good to know:

- **Images and video** need a few more steps, see [media](media.md).
- **Do not use a slider if 0 is a likely answer.** Research Package only stores the answer
  once the slider has moved. Use a list, as in `peg`, or show a hint, as in `nasa_tlx`.
- **Repeat the question if an item makes no sense without it.** Pass
  `footnote: 'introduction'`, as in `phq9`.
- **Extend `SurveyScorer`** if the scores are more than sums and means, as in `ipaq_sf`.
- **Set `safetyNotice`** if an answer could mean that a participant is in danger.

## 5. Add it to the lists

- Export it in `lib/src/surveys/surveys.dart`.
- Add it to `CarpSurveys`, as a constant and in `all`.
- Add it to the table in the [README](../README.md) and to
  [the changelog](releasing.md#the-changelog).

## 6. Test it

Every survey in `CarpSurveys.all` is checked automatically: ids, texts, translations, jumps
and JSON. You only have to add a scoring example to `test/surveys/scoring_test.dart`. Work it
out **by hand** from the published rules, not by running the code.

```bash
flutter test --update-goldens test/doc
```

```bash
flutter test
```

Then fill in the survey in the [example app](../example/), and ask a colleague to compare it
with the published form.
