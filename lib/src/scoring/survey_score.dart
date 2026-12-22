/// The score of one scale.
class ScaleScore {
  /// Creates a score with a [value] and the id of the [band] it is in.
  const ScaleScore(this.value, {this.band});

  /// The score.
  final num value;

  /// The name of the range the score is in, if the scale has such ranges.
  final String? band;

  /// This score as JSON.
  Map<String, Object?> toJson() => {
    'value': value,
    if (band != null) 'band': band,
  };

  @override
  String toString() => band == null ? '$value' : '$value ($band)';
}

/// The scores of a filled in survey.
class SurveyScore {
  /// Creates the scores of the survey with [surveyId].
  const SurveyScore(this.surveyId, this.scales);

  /// The name of the scale which covers the whole survey.
  static const totalScale = 'total';

  /// The survey that was scored.
  final String surveyId;

  /// The scores by scale. Scales with unanswered questions are not included.
  final Map<String, ScaleScore> scales;

  /// The overall score, or `null` if the survey has none or is incomplete.
  num? get total => scales[totalScale]?.value;

  /// The name of the range the overall score is in, if any.
  String? get band => scales[totalScale]?.band;

  /// The score of [scale], or `null` if there is none or it is incomplete.
  ScaleScore? operator [](String scale) => scales[scale];

  /// These scores as JSON, for example to upload with the answers.
  Map<String, Object?> toJson() => {
    'survey': surveyId,
    'scales': scales.map((id, score) => MapEntry(id, score.toJson())),
  };

  @override
  String toString() => '$surveyId: $scales';
}
