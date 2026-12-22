import 'package:research_package/research_package.dart';

import '../../model/model.dart';

/// A report of a possible cardiovascular event, right after it happened.
///
/// Typically shown when the participant marks an event, for example by tapping
/// a heart monitor.
final class CvdEventSurvey extends Survey {
  /// Creates the survey.
  const CvdEventSurvey();

  static const _minutesInADay = 1440;

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'cvd_event',
    name: 'Cardiovascular event',
    category: SurveyCategory.physicalHealth,
    minutesToComplete: 2,
    expire: Duration(hours: 4),
    license: SurveyLicense.carp,
    references: [
      SurveyReference(
        'Copenhagen Research Platform (CARP), Technical University of Denmark. '
        'Not a validated instrument.',
        url: 'https://carp.dk',
      ),
    ],
    translations: [
      SurveyTranslation.originalEnglish(),
      SurveyTranslation('da', TranslationStatus.draft),
    ],
    safetyNotice:
        'Participants may fill this in during an emergency. The introduction '
        'tells them that nobody is watching the answers and to call for help. '
        'Keep that text unless the study does monitor events.',
  );

  @override
  RPOrderedTask createTask() => steps.task([
    steps.question(
      'time',
      RPDateTimeAnswerFormat(
        dateTimeAnswerStyle: RPDateTimeAnswerStyle.DateAndTime,
      ),
    ),
    steps.multipleChoice('symptoms', [
      1,
      2,
      3,
      4,
      5,
      6,
      7,
    ], options: 'symptom_options'),
    steps.question(
      'duration',
      RPIntegerAnswerFormat(
        minValue: 0,
        maxValue: _minutesInADay,
        suffix: textKey('units.minutes'),
      ),
      optional: true,
    ),
    steps.singleChoice('activity', [
      1,
      2,
      3,
      4,
      5,
      6,
      7,
      8,
      9,
    ], options: 'activity_options'),
    steps.question(
      'note',
      RPTextAnswerFormat(hintText: textKey('note_hint')),
      optional: true,
    ),
  ]);
}
