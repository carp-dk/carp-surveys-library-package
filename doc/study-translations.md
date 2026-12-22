# Translations in apps and studies

A survey only has translation keys, such as `survey.who5.title`. The texts come from your app
if it has them, and otherwise from this library.

The library uses the same format as CARP studies: a flat list of texts, with keys which start
with `survey.<survey id>.`, and `survey.common.` for shared texts.

This page is about using translations. See [translations](translations.md) for adding a
language to the library.

## Which text is shown

The first one which is there:

1. your app, including what it downloads for the study
2. this library, in the language of the app
3. this library, in English

Three kinds of texts from your app count as missing for a survey key: blank ones, ones which
only repeat the key, and the unchanged English text of the library. Apps often fill in English
for what is not translated, and that should not hide a translation in the library.

## In the app

Put the loaders of your app inside `SurveyLocalizationLoader`:

```dart
RPLocalizationsDelegate(
  loaders: [
    SurveyLocalizationLoader(
      appLoaders: [
        const AssetLocalizationLoader(), // assets/lang/<language>.json
        studyLoader, // downloads the translations of the study
      ],
    ),
  ],
);
```

- `appLoaders` can be any `LocalizationLoader`. Later ones win over earlier ones.
- All their texts are loaded, not only the ones about surveys.
- A loader has to return an empty map if it has nothing, for example without internet.
- Call `reload()` on the delegate when new texts have arrived, and build the app again. The
  library then uses them.

If your app combines several languages itself, `loadLanguage('da')` gives you the texts of the
library in one language, without English for the missing ones.

## In a study on the server

Studies are created with a Flutter test, which writes the protocol and one file per language
for you to upload. The same loader adds the texts of the library to those files. Use it where
the study loads its own texts, which is `getLocalizations` in most studies:

```dart
/// The surveys of the library this study uses.
const librarySurveys = [CarpSurveys.who5, CarpSurveys.phq9];
```

```dart
@override
Future<Map<String, String>> getLocalizations(
  Locale locale, {
  bool refresh = false,
}) => const SurveyLocalizationLoader(
  surveys: librarySurveys,
  appLoaders: [AssetLocalizationLoader()], // the texts of the study
).load(locale);
```

The result is what CARP apps expect: one flat list of texts, with the ones of the study.

```json
{
  "study.title": "Mit studie",
  "survey.who5.title": "WHO-5 Trivselsindeks"
}
```

Apps which do not have this library can show the surveys too, as long as the texts are
uploaded and the survey has no [images or video](media.md) in the library.

### Check it before you upload

Some surveys are only in English. This test fails if participants would see English texts:

```dart
test('everything is translated to Danish', () async {
  const loader = SurveyLocalizationLoader(
    surveys: librarySurveys,
    appLoaders: [AssetLocalizationLoader()],
  );
  expect(await loader.untranslatedKeys(const Locale('da')), isEmpty);
});
```

If your study already checks that all `survey.` keys have a text, it now checks the ones of
the library too.

### Updates

Uploaded texts win over the ones in the app, so a running study keeps its wording when the
library changes. Create and upload the files again to get the new texts.

## Changing a text

Add the key to the translation files of your app or study:

```json
{
  "survey.audit.introduction": "A standard drink is one bottle of beer ..."
}
```

- The keys are the ones in the [translation files](../assets/lang/) of the library.
- A text for `survey.common.`, such as the closing page, changes all surveys of the library.
- **Add it in every language you use.** If your app fills in English for missing texts, a
  changed English text is also shown in the other languages.
- Only change titles, descriptions and introductions. With changed questions it is no longer the
  same instrument.

## Adding a language in your study

You can translate a survey in your own files, without waiting for the library. Use the exact
wording of the published version, if there is one, and consider
[adding it to the library](translations.md#adding-a-language-to-a-survey).
