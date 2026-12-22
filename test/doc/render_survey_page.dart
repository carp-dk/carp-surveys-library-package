import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';

import '../support/files.dart';
import 'markdown.dart';

/// The page about one survey.
String renderSurveyPage(Survey survey) {
  final metadata = survey.metadata;
  final english = textsOf(survey.id, 'en');
  final sections = [
    generatedNote,
    '# ${metadata.name}',
    english[survey.description],
    _facts(survey),
    if (metadata.safetyNotice case final notice?) '> [!WARNING]\n> $notice',
    if (survey.scorer case final scorer?) _scores(scorer),
    '## Languages',
    table(
      ['Language', 'Status', 'Source'],
      [
        for (final translation in metadata.translations)
          [
            translation.languageCode,
            translation.status.name,
            translation.source ?? '-',
          ],
      ],
    ),
    if (metadata.adaptations.isNotEmpty) ...[
      '## Differences from the published form',
      bullets(metadata.adaptations),
    ],
    if (metadata.media.isNotEmpty) ...[
      '## Images, video and sound',
      bullets([
        for (final media in metadata.media) '`${media.file}`: ${media.credit}',
      ]),
    ],
    '## Licence',
    _license(metadata.license),
    '## References',
    bullets(metadata.references.map(cite)),
  ];
  return '${sections.join('\n\n')}\n';
}

String _facts(Survey survey) {
  final metadata = survey.metadata;
  final recallPeriod = metadata.recallPeriod;
  final shared = metadata.sharedCategories.map((category) => category.label);
  return table(
    ['Id', '`${survey.id}`'],
    [
      ['Category', metadata.category.label],
      if (shared.isNotEmpty) ['Also in', shared.join(', ')],
      ['Time to complete', '${survey.minutesToComplete} min'],
      ['Suggested expiry', inWords(survey.expire)],
      if (recallPeriod != null)
        ['Asks about', 'the last ${inWords(recallPeriod)}'],
    ],
  );
}

String _scores(SurveyScorer scorer) {
  final rows = scorer is ScaleScorer
      ? [
          for (final scale in scorer.scales)
            ['`${scale.id}`', scale.items.join(', '), _bands(scale)],
        ]
      : [
          for (final id in scorer.scaleIds)
            ['`$id`', 'See `${scorer.runtimeType}`', '-'],
        ];
  return '## Scores\n\n${table(['Scale', 'Items', 'Bands from'], rows)}';
}

String _bands(Scale scale) => scale.bands.isEmpty
    ? '-'
    : scale.bands.map((band) => '${band.min} `${band.id}`').join(', ');

String _license(SurveyLicense license) => bullets([
  'Terms: ${license.name}${license.url == null ? '' : ' (<${license.url}>)'}',
  'Commercial use: ${commercialUse(license)}',
  'Credit: ${license.attribution}',
]);
