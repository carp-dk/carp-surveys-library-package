/// Whether the terms of an instrument allow using it commercially.
enum CommercialUse {
  /// The terms allow commercial use.
  allowed,

  /// The terms only allow non-commercial use.
  prohibited,

  /// The terms do not say, so ask the rights holder first.
  unspecified,
}

/// The terms under which the text of a survey can be used.
///
/// These terms cover the questionnaire itself. The code of this package has
/// its own licence, see the `LICENSE` file.
class SurveyLicense {
  /// Creates the terms of use of a survey.
  const SurveyLicense({
    required this.name,
    required this.attribution,
    this.commercialUse = CommercialUse.unspecified,
    this.url,
  });

  /// The terms of surveys written by CARP.
  static const carp = SurveyLicense(
    name: 'MIT',
    attribution:
        'Copenhagen Research Platform (CARP), Technical University of Denmark',
    commercialUse: CommercialUse.allowed,
    url: 'https://carp.dk',
  );

  /// The name of the licence, or a short description of the terms.
  final String name;

  /// The credit to give when using the survey or publishing results from it.
  final String attribution;

  /// Whether commercial use is allowed.
  final CommercialUse commercialUse;

  /// Where the terms are published.
  final String? url;
}
