import '../model/survey.dart';
import '../model/survey_media.dart';

/// The paths of media files, in the form Research Package needs them.
extension MediaPaths on Survey {
  /// The path of an image which is one of the answers to a question.
  ///
  /// Research Package only shows images which are in the app as answers.
  String choiceImagePath(String file) {
    if (SurveyMedia.isWebAddress(file)) {
      throw ArgumentError.value(file, 'images', 'Has to be a file in the app');
    }
    return mediaFile(file);
  }

  /// The path of a sound.
  ///
  /// Research Package looks for sounds in the `assets` folder of the app, and
  /// so cannot play files which come with a package.
  String audioPath(String file) {
    const appFolder = 'assets/';
    final path = mediaFile(file);
    if (SurveyMedia.isWebAddress(path)) return path;
    if (path.startsWith(appFolder)) return path.substring(appFolder.length);
    throw ArgumentError.value(
      file,
      'audio',
      'Has to be a web address, as sounds in a package cannot be played',
    );
  }
}
