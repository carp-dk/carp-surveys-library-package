import 'package:research_package/research_package.dart';

import '../../model/model.dart';
import '../../scoring/scoring.dart';

/// The NASA Task Load Index, unweighted (Raw NASA-TLX).
///
/// Six ratings of the workload of a task, giving a score from 0 to 100.
final class NasaTlxSurvey extends Survey {
  /// Creates the survey.
  const NasaTlxSurvey();

  static const _items = [
    'mental_demand',
    'physical_demand',
    'temporal_demand',
    'performance',
    'effort',
    'frustration',
  ];

  @override
  SurveyMetadata get metadata => const SurveyMetadata(
    id: 'nasa_tlx',
    name: 'NASA Task Load Index (NASA-TLX)',
    category: SurveyCategory.usability,
    minutesToComplete: 2,
    expire: Duration(hours: 4),
    license: SurveyLicense(
      name: 'Public domain (work of the US government)',
      attribution:
          'Human Performance Research Group, NASA Ames Research Center',
      commercialUse: CommercialUse.allowed,
      url:
          'https://www.nasa.gov/human-systems-integration-division/nasa-task-load-index-tlx/',
    ),
    references: [
      SurveyReference(
        'Hart SG, Staveland LE. Development of NASA-TLX (Task Load Index): '
        'Results of empirical and theoretical research. Advances in '
        'Psychology. 1988;52:139-183.',
        doi: '10.1016/S0166-4115(08)62386-9',
      ),
      SurveyReference(
        'Hart SG. NASA-Task Load Index (NASA-TLX); 20 years later. Proceedings '
        'of the Human Factors and Ergonomics Society Annual Meeting. '
        '2006;50(9):904-908.',
        doi: '10.1177/154193120605000909',
      ),
    ],
    adaptations: [
      'The 15 comparisons used to weight the ratings are left out. The score is '
          'the plain mean, known as Raw TLX.',
      'Ratings are made on a slider from 0 to 100 in steps of 5, which gives '
          'the 21 positions of the paper form. The number is visible.',
    ],
  );

  /// The ratings and their mean. A high performance rating means failure, as
  /// on the paper form, so it adds to the workload without being reversed.
  @override
  SurveyScorer get scorer => const ScaleScorer([
    Scale.total(_items, method: ScaleMethod.mean),
    Scale('mental_demand', ['mental_demand']),
    Scale('physical_demand', ['physical_demand']),
    Scale('temporal_demand', ['temporal_demand']),
    Scale('performance', ['performance']),
    Scale('effort', ['effort']),
    Scale('frustration', ['frustration']),
  ]);

  @override
  RPOrderedTask createTask() => steps.task([
    for (final item in _items)
      steps.question(
        item,
        RPSliderAnswerFormat(minValue: 0, maxValue: 100, divisions: 20),
        footnote: item == 'performance' ? 'performance_hint' : 'rating_hint',
      ),
  ]);
}
