import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';

/// The note at the top of every generated file.
const generatedNote =
    '<!-- Generated from the code. To change it, edit the survey and run:\n'
    '     flutter test --update-goldens test/doc -->';

/// The section of this package on the documentation site.
const documentation =
    'https://docs.carp.dk/docs/flutter-plugins/surveys-library';

/// A Markdown table.
String table(List<String> header, Iterable<List<String>> rows) => [
  header,
  [for (final _ in header) '---'],
  ...rows,
].map((cells) => '| ${cells.join(' | ')} |').join('\n');

/// A Markdown list.
String bullets(Iterable<String> items) =>
    items.map((item) => '- $item').join('\n');

/// The languages of [survey] with their status, such as `en, da (official)`.
String languages(Survey survey) => survey.metadata.translations
    .map(
      (translation) => translation.status == TranslationStatus.original
          ? translation.languageCode
          : '${translation.languageCode} (${translation.status.name})',
    )
    .join(', ');

/// The [duration] in words.
String inWords(Duration duration) {
  final (count, unit) = duration.inHours % 24 == 0
      ? (duration.inDays, 'day')
      : (duration.inHours, 'hour');
  return '$count $unit${count == 1 ? '' : 's'}';
}

/// Whether commercial use is allowed, in one or two words.
String commercialUse(SurveyLicense license) => switch (license.commercialUse) {
  CommercialUse.allowed => 'Yes',
  CommercialUse.prohibited => '**No**',
  CommercialUse.unspecified => 'Ask first',
};

/// A [reference] with a link.
String cite(SurveyReference reference) => reference.link == null
    ? reference.citation
    : '${reference.citation} <${reference.link}>';
