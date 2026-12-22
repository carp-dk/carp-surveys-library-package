import '../../model/model.dart';

/// What the Patient Health Questionnaire surveys have in common.
abstract final class PhqForms {
  /// The answer values, from "Not at all" to "Nearly every day".
  static const answers = [0, 1, 2, 3];

  /// The path of the question every item belongs to.
  ///
  /// It is shown below each item, because an item such as "Trouble relaxing"
  /// makes no sense on a page of its own.
  static const stem = 'introduction';

  /// The terms printed on the forms.
  static const license = SurveyLicense(
    name: 'No permission required to reproduce, translate or distribute',
    attribution:
        'Developed by Drs. Robert L. Spitzer, Janet B.W. Williams, Kurt '
        'Kroenke and colleagues, with an educational grant from Pfizer Inc.',
    commercialUse: CommercialUse.allowed,
    url: 'https://www.phqscreeners.com',
  );

  /// Where the translations were published.
  static const translationSource = 'The form published on phqscreeners.com.';

  /// How the surveys differ from the paper forms.
  static const adaptations = [
    'One item per page, with the question it belongs to repeated below it.',
  ];
}
