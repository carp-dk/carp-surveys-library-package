# Example app

Lists all surveys by category. Tap one to fill it in and see its scores. The
menu at the top changes the language.

The folders for Android, iOS and the other platforms are not in the repository,
as they only contain generated files. Create the ones you need first:

```bash
flutter create --platforms=ios,android .
```

```bash
flutter run
```

- [`main.dart`](lib/main.dart) sets up the translations.
- [`catalog_page.dart`](lib/catalog_page.dart) lists the surveys by category.
- [`survey_page.dart`](lib/survey_page.dart) shows a survey and scores it.
