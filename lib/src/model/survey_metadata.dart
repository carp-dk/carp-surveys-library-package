import 'survey_category.dart';
import 'survey_license.dart';
import 'survey_media.dart';
import 'survey_reference.dart';
import 'survey_translation.dart';

/// Everything there is to know about a survey, apart from its questions.
class SurveyMetadata {
  /// Creates the description of a survey.
  const SurveyMetadata({
    required this.id,
    required this.name,
    required this.category,
    required this.license,
    required this.references,
    required this.minutesToComplete,
    required this.expire,
    this.sharedCategories = const {},
    this.translations = const [SurveyTranslation.originalEnglish()],
    this.media = const [],
    this.recallPeriod,
    this.adaptations = const [],
    this.safetyNotice,
  });

  /// The unique identifier, such as `who5`.
  ///
  /// It is part of the task and step identifiers in collected data, so it
  /// never changes once a survey has been released.
  final String id;

  /// The English name of the instrument, for researchers and developers.
  final String name;

  /// The home category, which is the folder the survey is in.
  final SurveyCategory category;

  /// The other categories the survey is relevant to.
  final Set<SurveyCategory> sharedCategories;

  /// The terms of use of the questionnaire.
  final SurveyLicense license;

  /// Where the survey comes from. The first one is the source to cite.
  final List<SurveyReference> references;

  /// The languages the survey is available in.
  final List<SurveyTranslation> translations;

  /// The images, videos and sounds the survey uses.
  final List<SurveyMedia> media;

  /// How long it typically takes to fill in the survey.
  final int minutesToComplete;

  /// A suggestion for how long the survey stays available to a participant.
  final Duration expire;

  /// The period the questions ask about, or `null` if they ask about now or
  /// about life in general.
  ///
  /// Asking again sooner than this makes the answers overlap.
  final Duration? recallPeriod;

  /// How the survey in the app differs from the published form.
  final List<String> adaptations;

  /// What a study needs to have in place before using this survey.
  final String? safetyNotice;

  /// The home category followed by the shared ones.
  Set<SurveyCategory> get categories => {category, ...sharedCategories};

  /// The translation into [languageCode], or `null` if there is none.
  SurveyTranslation? translationFor(String languageCode) {
    for (final translation in translations) {
      if (translation.languageCode == languageCode) return translation;
    }
    return null;
  }
}
