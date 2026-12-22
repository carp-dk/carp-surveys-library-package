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
- `SurveyLocalizationLoader` to load the texts, with English as the fallback.
