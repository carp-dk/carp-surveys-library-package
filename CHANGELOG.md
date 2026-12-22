# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html). A new id or answer value for a released survey is a breaking change, because it changes the data a study collects.

## [Unreleased]

## [0.1.0] - 2026-12-22

The first version, with ready-made surveys for Research Package and CARP studies.

### Added

- **20 surveys in 9 categories:** WHO-5, SWLS, HRQOL-4, PHQ-9, PHQ-4, GAD-7, DASS-21, K6, BFI-10, Rosenberg Self-Esteem Scale, daily sleep, daily stress, AUDIT, IPAQ short form, PEG, daily symptoms, cardiovascular event, SUS, NASA-TLX and demographics.
- **Scores for 15 of them.** Where cut-offs are published, the scores have them too, such as "mild" or "severe" for PHQ-9.
- **Translations:** all surveys are in English, 9 are in Danish, 7 in Spanish, 5 in German and 4 in French. Each one says whether it is the official wording.
- **The texts of your app or study come first.** The library fills in what they do not have, in the language of the app or else in English.
- **Translation files for studies:** the library creates the files to upload to the CARP server, and lists the texts which are only in English.
- **Images, video and sound** in surveys, and pictures as answers.
- **A catalogue** to find surveys by category, language or id.
- **The source of every survey:** what to cite, the terms of use, and how it differs from the published form.
- **Support for Research Package 2.4 and newer.**

[Unreleased]: https://github.com/carp-dk/carp-surveys-library-package/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/carp-dk/carp-surveys-library-package/releases/tag/v0.1.0
