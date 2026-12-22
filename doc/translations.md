# Translations

Every survey has a folder with one JSON file per language. The folders are grouped by the [home
category](categories.md) of the survey, the same as the code:

```text
assets/lang/
  common/                 Texts which all surveys share, such as the closing page
  mental_health/
    phq9/
      da.json
      en.json
  wellbeing/
    who5/
      da.json
      en.json
```

The file name is the two-letter language code. `en.json` is always there. It is used for every
language a survey is not translated to.

Apps and studies can replace any text, see [translations in apps and
studies](study-translations.md).

## A translation file

The files have the same format as the ones CARP studies upload to the server: a flat list, with
the full key of every text.

```json
{
  "survey.who5.title": "WHO-5 Trivselsindeks",
  "survey.who5.description": "Fem udsagn om, hvordan du har haft det ...",
  "survey.who5.introduction": "Vælg venligst ved hvert af de 5 udsagn ...",
  "survey.who5.items.1": "I de sidste 2 uger har jeg været glad og i godt humør",
  "survey.who5.options.5": "Hele tiden",
  "survey.who5.options.0": "På intet tidspunkt"
}
```

A key is `survey.<survey id>.` and one of these:

- `title` and `description` are shown in lists of tasks.
- `introduction` is the text of the first page.
- `items` are the questions.
- `options` are the answers. The keys are the **values in the collected data**, so do not
  change them.

The keys of shared texts start with `survey.common.`.

A study needs one file per language with all its texts. The library [creates
it](study-translations.md#in-a-study-on-the-server), so there is no need to copy these files.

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
