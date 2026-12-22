import 'dart:math';

import '../../scoring/scoring.dart';

/// Scores the IPAQ-SF by the 2005 guidelines of the IPAQ Research Committee.
///
/// The total is in MET-minutes per week, in the bands `low`, `moderate` and
/// `high`. The section numbers in the code refer to the guidelines.
final class IpaqSfScorer implements SurveyScorer {
  /// Creates the scorer.
  const IpaqSfScorer();

  /// The scale with the minutes spent sitting on a weekday.
  static const sittingScale = 'sitting_minutes';

  // Energy use of each activity, in multiples of resting (section 5.2).
  static const _mets = {'vigorous': 8.0, 'moderate': 4.0, 'walking': 3.3};

  // Limits in minutes per day (sections 7.2 to 7.4).
  static const _maxTotalMinutes = 960;
  static const _minMinutes = 10;
  static const _maxMinutes = 180;

  @override
  Set<String> get scaleIds => {
    SurveyScore.totalScale,
    ..._mets.keys,
    sittingScale,
  };

  @override
  SurveyScore score(SurveyAnswers answers) {
    final activities = _activities(answers);
    final sitting = _minutes(answers, 'sitting');
    return SurveyScore(answers.surveyId, {
      if (activities != null) ..._activityScores(activities),
      sittingScale: ?(sitting == null ? null : ScaleScore(sitting)),
    });
  }

  Map<String, ScaleScore> _activityScores(Map<String, _Activity> activities) {
    final total = activities.values.fold<double>(0, (sum, a) => sum + a.score);
    return {
      SurveyScore.totalScale: ScaleScore(
        total,
        band: _category(activities, total),
      ),
      for (final MapEntry(key: id, value: activity) in activities.entries)
        id: ScaleScore(activity.score),
    };
  }

  /// The cleaned activities, or `null` if the case has to be left out because
  /// an answer is missing (section 7.1) or unreasonably high (section 7.2).
  Map<String, _Activity>? _activities(SurveyAnswers answers) {
    final minutes = <String, num>{};
    for (final id in _mets.keys) {
      final days = answers['${id}_days'];
      if (days == null) return null;
      final time = days == 0 ? 0 : _minutes(answers, id);
      if (time == null) return null;
      minutes[id] = time;
    }
    if (minutes.values.reduce((a, b) => a + b) > _maxTotalMinutes) return null;

    return minutes.map((id, time) {
      // Activity of less than 10 minutes does not count (section 7.3).
      final counts = time >= _minMinutes;
      return MapEntry(
        id,
        _Activity(
          met: _mets[id]!,
          days: counts ? answers['${id}_days']! : 0,
          minutes: counts ? min(time, _maxMinutes) : 0,
        ),
      );
    });
  }

  /// Hours and minutes as minutes, or `null` if neither is answered.
  num? _minutes(SurveyAnswers answers, String activity) {
    final hours = answers['${activity}_hours'];
    final minutes = answers['${activity}_minutes'];
    if (hours == null && minutes == null) return null;
    // 15 hours is taken as 15 minutes in the wrong field (section 7.1).
    if (hours == 15) return 15 + (minutes ?? 0);
    return (hours ?? 0) * 60 + (minutes ?? 0);
  }

  /// The level of physical activity (section 5.3).
  static String _category(Map<String, _Activity> activities, double total) {
    final vigorous = activities['vigorous']!;
    final days = activities.values.fold<num>(0, (sum, a) => sum + a.days);
    final halfHourDays = [activities['moderate']!, activities['walking']!]
        .where((activity) => activity.minutes >= 30)
        .fold<num>(0, (sum, activity) => sum + activity.days);

    if (vigorous.days >= 3 && total >= 1500) return 'high';
    if (days >= 7 && total >= 3000) return 'high';
    if (vigorous.days >= 3 && vigorous.minutes >= 20) return 'moderate';
    if (halfHourDays >= 5) return 'moderate';
    if (days >= 5 && total >= 600) return 'moderate';
    return 'low';
  }
}

/// The time spent on one kind of activity, after cleaning.
class _Activity {
  const _Activity({
    required this.met,
    required this.days,
    required this.minutes,
  });

  final double met;
  final num days;
  final num minutes;

  /// MET-minutes per week.
  double get score => met * days * minutes;
}
