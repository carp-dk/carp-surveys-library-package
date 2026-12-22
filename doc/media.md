# Images, video and sound

Surveys can show images, video and sound, and use pictures as answers. None of the surveys in
the library needs this yet. The [example app](../example/lib/mood_survey.dart) has one which
does.

## Adding media to a survey

1. Check that you are allowed to share the files. The terms can be different from the ones of
   the questionnaire.
2. Put the files in `assets/media/<survey id>/`, and add the folder to `assets` in
   `pubspec.yaml`.
3. List them in the metadata, with who made them and the terms of use:

   ```dart
   media: [
     SurveyMedia('foot.png', credit: 'Jane Doe, CC BY 4.0'),
     SurveyMedia('https://example.org/exercise.mp4', credit: 'Example Clinic'),
   ],
   ```

4. Use them by name or web address:

   ```dart
   steps.explanation('exercise', video: 'https://example.org/exercise.mp4'),
   steps.imageChoice('mood', {1: 'sad.png', 2: 'happy.png'}),
   ```

The texts below pictures are the `options` in the translation files, as for other answers.

The tests fail if a file is missing, not listed, not used, or larger than 500 KB. **Every app
with this library contains all its files**, also the ones of surveys it does not use. Put larger
files, such as most videos, on a server.

## What is possible

| | In the library | In your app | Web address |
| --- | --- | --- | --- |
| Image on a page | Yes | Yes | Yes |
| Video on a page | Yes | Yes | Yes |
| Sound on a page | No | Yes | Yes |
| Picture as an answer | Yes | Yes | No |

The two gaps are limits of Research Package 4.0. `steps` gives an error if you try.

- **The text is below the image, outside the screen.** An image takes up the whole page, and
  participants have to scroll. Do not put important instructions there.
- **Media is the same in every language.** Avoid text in images, and speech in videos.

## In your own survey

Say where the files are, as for the [translations](using-surveys.md#your-own-surveys):

```dart
@override
String get mediaPath => 'assets/surveys/mood/media';
```

## In a study on the server

A protocol only has the path of a file, not the file itself. The app needs this library to show
its media. For other apps, use a web address instead:

```dart
final task = survey.createTask();
for (final step in task.steps.whereType<RPInstructionStep>()) {
  if (step.identifier == survey.stepId('exercise')) {
    step.videoPath = 'https://example.org/exercise.mp4';
  }
}
```

You can replace an image or video of the library in the same way.
