/// The topics surveys are grouped by.
///
/// Every survey has exactly one *home* category, which is also the folder its
/// code is in, and any number of *shared* categories it is relevant to as
/// well. How to choose them is described in the [documentation][docs].
///
/// [docs]: https://docs.carp.dk/docs/flutter-plugins/surveys-library/contributing/choosing-categories
enum SurveyCategory {
  /// Well-being, life satisfaction and health-related quality of life.
  wellbeing('wellbeing', 'Well-being and quality of life'),

  /// Symptoms of depression, anxiety and psychological distress.
  mentalHealth('mental_health', 'Mental health'),

  /// Stable traits and how people see themselves.
  personality('personality', 'Personality and self-image'),

  /// Sleep quality and duration.
  sleep('sleep', 'Sleep'),

  /// Perceived stress.
  stress('stress', 'Stress'),

  /// Health behaviour such as physical activity, alcohol and smoking.
  lifestyle('lifestyle', 'Lifestyle and health behaviour'),

  /// Pain, bodily symptoms and medical events.
  physicalHealth('physical_health', 'Physical health and symptoms'),

  /// Usability of a system and the workload of a task.
  usability('usability', 'Usability and workload'),

  /// Background information about the participant.
  background('background', 'Background information');

  const SurveyCategory(this.id, this.label);

  /// The stable identifier, which is also the folder name of the category.
  final String id;

  /// The English name of the category, for documentation and menus.
  final String label;
}
