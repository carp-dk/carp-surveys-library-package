import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:research_package/research_package.dart';

/// A survey which is part of this app instead of the library.
///
/// The answers are pictures.
final class MoodSurvey extends Survey {
  const MoodSurvey();

  static const _credit = 'Made for this example, MIT licence';

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'mood',
    name: 'Mood',
    category: SurveyCategory.wellbeing,
    minutesToComplete: 1,
    expire: Duration(hours: 12),
    license: SurveyLicense.carp,
    references: [SurveyReference('Written for this example.')],
    media: [
      SurveyMedia('1.png', credit: _credit),
      SurveyMedia('2.png', credit: _credit),
      SurveyMedia('3.png', credit: _credit),
      SurveyMedia('4.png', credit: _credit),
      SurveyMedia('5.png', credit: _credit),
    ],
  );

  @override
  String get translationsPath => 'assets/lang';

  @override
  String get mediaPath => 'assets/surveys/mood/media';

  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale.total(['now']),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    steps.imageChoice('now', {
      for (var value = 1; value <= 5; value++) value: '$value.png',
    }),
  ]);
}
