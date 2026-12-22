/// How far the wording of a translation can be trusted.
///
/// The status is about the questions, the answer options and the instructions.
/// Titles, descriptions and closing messages are written by this package.
enum TranslationStatus {
  /// The language the survey was written in.
  original,

  /// Published by the owner of the survey, or linked from the owner's site.
  official,

  /// Used in a CARP study or checked by a fluent speaker, but not validated.
  community,

  /// Not checked by a fluent speaker yet. Not loaded unless asked for.
  draft,
}

/// A language a survey is available in.
///
/// The texts are in `assets/lang/<category>/<survey id>/<languageCode>.json`.
class SurveyTranslation {
  /// Creates a translation into [languageCode].
  const SurveyTranslation(this.languageCode, this.status, {this.source});

  /// The original, English text.
  const SurveyTranslation.originalEnglish({String? source})
    : this('en', TranslationStatus.original, source: source);

  /// The two-letter language code, for example `da`.
  final String languageCode;

  /// How far the wording can be trusted.
  final TranslationStatus status;

  /// Where the wording comes from, and how it differs from the source if so.
  final String? source;
}
