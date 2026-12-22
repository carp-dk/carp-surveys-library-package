import '../model/survey.dart';
import '../surveys/surveys.dart';
import 'survey_catalog.dart';

/// All surveys in this package.
///
/// ```dart
/// RPUITask(task: CarpSurveys.who5.createTask())
/// ```
abstract final class CarpSurveys {
  // Well-being and quality of life

  /// WHO-5 Well-Being Index.
  static const who5 = Who5Survey();

  /// Satisfaction With Life Scale.
  static const swls = SwlsSurvey();

  /// CDC Healthy Days Core Module.
  static const hrqol4 = Hrqol4Survey();

  // Mental health

  /// Patient Health Questionnaire-9, on depression.
  static const phq9 = Phq9Survey();

  /// Patient Health Questionnaire-4, on anxiety and depression.
  static const phq4 = Phq4Survey();

  /// Generalized Anxiety Disorder-7.
  static const gad7 = Gad7Survey();

  /// Depression Anxiety Stress Scales, short version.
  static const dass21 = Dass21Survey();

  /// Kessler Psychological Distress Scale, short version.
  static const k6 = K6Survey();

  // Personality and self-image

  /// Big Five Inventory-10.
  static const bfi10 = Bfi10Survey();

  /// Rosenberg Self-Esteem Scale.
  static const rses = RsesSurvey();

  // Sleep

  /// Daily sleep quality and duration.
  static const dailySleep = DailySleepSurvey();

  // Stress

  /// Daily stress level.
  static const dailyStress = DailyStressSurvey();

  // Lifestyle and health behaviour

  /// Alcohol Use Disorders Identification Test.
  static const audit = AuditSurvey();

  /// International Physical Activity Questionnaire, short form.
  static const ipaqSf = IpaqSfSurvey();

  // Physical health and symptoms

  /// Pain intensity and interference.
  static const peg = PegSurvey();

  /// Daily symptoms of infection and illness.
  static const dailySymptoms = DailySymptomsSurvey();

  /// Report of a cardiovascular event.
  static const cvdEvent = CvdEventSurvey();

  // Usability and workload

  /// System Usability Scale.
  static const sus = SusSurvey();

  /// NASA Task Load Index, unweighted.
  static const nasaTlx = NasaTlxSurvey();

  // Background information

  /// Sex, age group and smoking habits.
  static const demographics = DemographicsSurvey();

  /// Every survey, in the order of the categories.
  static const List<Survey> all = [
    who5,
    swls,
    hrqol4,
    phq9,
    phq4,
    gad7,
    dass21,
    k6,
    bfi10,
    rses,
    dailySleep,
    dailyStress,
    audit,
    ipaqSf,
    peg,
    dailySymptoms,
    cvdEvent,
    sus,
    nasaTlx,
    demographics,
  ];

  /// Every survey, with ways to search them.
  static const catalog = SurveyCatalog(all);
}
