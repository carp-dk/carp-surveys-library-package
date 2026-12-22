/// A named range of a score, such as `mild` for a PHQ-9 score of 5 to 9.
///
/// Bands are for researchers. They come from the publications of the
/// instrument and are not a diagnosis, so do not show them to participants
/// without further thought.
class ScoreBand {
  /// Creates a band which starts at [min] and ends where the next one starts.
  const ScoreBand(this.id, {required this.min});

  /// The identifier of the band, in English.
  final String id;

  /// The lowest score in the band.
  final num min;

  /// The band in [bands] that [value] is in. [bands] go from low to high.
  static ScoreBand? find(Iterable<ScoreBand> bands, num value) {
    ScoreBand? match;
    for (final band in bands) {
      if (value >= band.min) match = band;
    }
    return match;
  }
}
