/// An image, video or sound which is part of a survey.
class SurveyMedia {
  /// Creates the description of [file].
  const SurveyMedia(this.file, {required this.credit});

  /// The name of a file in the media folder of the survey, or a web address.
  final String file;

  /// Who made it, and the terms of use.
  final String credit;

  /// Whether the file is on a server instead of in the app.
  bool get isOnline => isWebAddress(file);

  /// Whether Research Package downloads [path] instead of reading an asset.
  static bool isWebAddress(String path) =>
      path.startsWith('https://') || path.startsWith('http://');
}
