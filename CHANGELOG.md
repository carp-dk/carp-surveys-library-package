# Changelog

This project uses [semantic versioning](https://semver.org). A new id or answer
value for a released survey is a breaking change, because it changes the data a
study collects.

## 0.1.0

First version.

- 20 surveys in 9 categories: WHO-5, SWLS, HRQOL-4, PHQ-9, PHQ-4, GAD-7, DASS-21,
  K6, BFI-10, Rosenberg Self-Esteem Scale, daily sleep, daily stress, AUDIT,
  IPAQ short form, PEG, daily symptoms, cardiovascular event, SUS, NASA-TLX and
  demographics.
- Scoring for 15 of them.
- Texts in English, and in Danish, German, Spanish and French where a translation
  with a known source was available.
- `CarpSurveys.catalog` to find surveys by category, language or id.
- `SurveyLocalizationLoader` to load the texts. The ones of the app or study come
  first, then the ones of the library, with English as the fallback. It also creates
  the translation files a study uploads, and lists what is not translated.
- Translation files in the flat format of CARP studies, with keys such as
  `survey.who5.title`, in a folder per category and survey.
- Images, video and sound in surveys, and pictures as answers.
- Works with Research Package 2.4 and newer.
