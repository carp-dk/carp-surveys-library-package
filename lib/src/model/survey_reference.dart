/// A publication or website a survey comes from.
class SurveyReference {
  /// Creates a reference with a [citation], and a [doi] or [url] if it has one.
  const SurveyReference(this.citation, {this.doi, this.url});

  /// The full citation, ready to paste into a reference list.
  final String citation;

  /// The digital object identifier, without the `https://doi.org/` part.
  final String? doi;

  /// The address of the source, for sources without a [doi].
  final String? url;

  /// The address to open to read the source, or `null` if there is none.
  String? get link => doi == null ? url : 'https://doi.org/$doi';

  @override
  String toString() => link == null ? citation : '$citation $link';
}
