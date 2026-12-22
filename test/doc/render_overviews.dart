import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';

import 'markdown.dart';

/// The list of all surveys, by category.
String renderCatalog(SurveyCatalog catalog) {
  final sections = [
    for (final category in catalog.categories) _category(catalog, category),
  ];
  return '''
$generatedNote

# Surveys

${catalog.surveys.length} surveys in ${catalog.categories.length} categories.
What the language statuses mean is explained in
[translations](../translations.md), and how the categories work in
[categories](../categories.md).

${sections.join('\n\n')}
''';
}

String _category(SurveyCatalog catalog, SurveyCategory category) {
  final own = catalog.inCategory(category, includeShared: false);
  final shared = catalog.inCategory(category).skip(own.length);
  final rows = own.map(
    (survey) => [
      '[${survey.metadata.name}](${survey.id}.md)',
      '`${survey.id}`',
      '${survey.minutesToComplete} min',
      survey.scorer == null ? '-' : 'Yes',
      languages(survey),
    ],
  );
  final alsoRelevant = shared
      .map((survey) => '[`${survey.id}`](${survey.id}.md)')
      .join(', ');
  return [
    '## ${category.label}',
    table(['Survey', 'Id', 'Time', 'Scored', 'Languages'], rows),
    if (shared.isNotEmpty) 'Also relevant: $alsoRelevant',
  ].join('\n\n');
}

/// The sources of all surveys.
String renderReferences(SurveyCatalog catalog) {
  final sections = catalog.surveys.map(
    (survey) =>
        '**[${survey.metadata.name}](surveys/${survey.id}.md)**\n\n'
        '${bullets(survey.metadata.references.map(cite))}',
  );
  return '''
$generatedNote

# References

Where the surveys come from. When you publish results, cite the first reference
of every survey you used.

${sections.join('\n\n')}
''';
}

/// The terms of use of all surveys.
String renderLicenses(SurveyCatalog catalog) {
  final rows = catalog.surveys.map((survey) {
    final license = survey.metadata.license;
    final name = license.url == null
        ? license.name
        : '[${license.name}](${license.url})';
    return [
      survey.metadata.name,
      name,
      commercialUse(license),
      license.attribution,
    ];
  });
  return '''
$generatedNote

# Survey licences

The code of this package has the [MIT licence](LICENSE). The questionnaires do
not: each one is under the terms below, and so are its files in
`assets/translations/`. How these terms were checked, and which surveys are left
out because of their terms, is in [licensing](doc/licensing.md).

${table(['Survey', 'Terms', 'Commercial use', 'Credit'], rows)}

## WHO-5

If you translate the WHO-5 yourself, WHO asks you to add this text:

> This translation was not created by the World Health Organization (WHO). WHO
> is not responsible for the content or accuracy of this translation. The
> original English edition shall be the binding and authentic edition.

The translations in this package were made before 2024 by the Psychiatric Centre
North Zealand and are published by WHO with the same reservation.
''';
}
