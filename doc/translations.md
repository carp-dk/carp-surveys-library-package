# Translations

The texts of a survey are in `assets/translations/<survey id>/`, with one JSON file per
language. The file name is the two-letter language code, such as `da.json`.

`en.json` is always there. It is used for every language a survey is not translated to.

## A translation file

```json
{
  "title": "WHO-5 Trivselsindeks",
  "description": "Fem udsagn om, hvordan du har haft det ...",
  "introduction": "Vælg venligst ved hvert af de 5 udsagn ...",
  "items": {
    "1": "I de sidste 2 uger har jeg været glad og i godt humør"
  },
  "options": {
    "5": "Hele tiden",
    "0": "På intet tidspunkt"
  }
}
```

- `title` and `description` are shown in lists of tasks.
- `introduction` is the text of the first page.
- `items` are the questions.
- `options` are the answers. The keys are the **values in the collected data**, so do not
  change them.

Texts which all surveys share, such as the closing page, are in
`assets/translations/common/`.

## Adding a language to a survey

1. **Look for an official translation.** Many instruments have a validated version in your
   language, and answers are only comparable if you use its exact wording. Check that you
   are allowed to share it, too.
2. Copy `en.json` to `<language>.json` and translate the texts. Keep all keys.
3. Add the language to `translations` in the survey, for example in
   `lib/src/surveys/wellbeing/who5_survey.dart`:

   ```dart
   SurveyTranslation(
     'sv',
     TranslationStatus.official,
     source: 'The form published on example.org.',
   ),
   ```

4. If the language is new, also translate `common/en.json`, and add the language to
   `commonLanguages` in
   [`SurveyLocalizationLoader`](../lib/src/localization/survey_localization_loader.dart).
5. Update the documentation and run the tests:

   ```bash
   flutter test --update-goldens test/doc
   ```

   ```bash
   flutter test
   ```

The tests fail if a key is missing, a text is empty, or a file is not in the metadata.

## Status

| Status | Meaning | Loaded by default |
| --- | --- | --- |
| `original` | The language the survey was written in | Yes |
| `official` | Published by the owner, or linked from the owner's site | Yes |
| `community` | Used in a CARP study or checked by a fluent speaker, not validated | Yes |
| `draft` | Not checked by a fluent speaker yet | No |

The status is about the questions, answers and instructions. Titles, descriptions and
closing pages are always written by us.

To try out drafts:

```dart
const SurveyLocalizationLoader(includeDrafts: true)
```

To turn a draft into a `community` translation, have a fluent speaker read it next to the
English text, change the status, and say in `source` who checked it.

## Buttons

Buttons such as "Next" come from Research Package, which has English, Danish, French,
Spanish, Portuguese, Hungarian and Chinese. For other languages, such as German, add the
[button texts](https://github.com/carp-dk/research.package/tree/master/assets/lang) to the
translations of your app.

## Wanted

AUDIT, DASS-21, HRQOL-4, IPAQ-SF, K6, NASA-TLX, PEG, RSES and SUS are only in English so far.
Look for a published translation before writing a new one. The Danish drafts of
`daily_symptoms` and `cvd_event` need a fluent speaker to check them.
