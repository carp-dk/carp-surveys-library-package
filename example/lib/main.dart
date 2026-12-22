import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:research_package/research_package.dart';

import 'catalog_page.dart';
import 'mood_survey.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  ResearchPackage.ensureInitialized();
  runApp(const ExampleApp());
}

/// The languages to choose from.
const languages = {
  'en': 'English',
  'da': 'Dansk',
  'de': 'Deutsch',
  'es': 'Español',
  'fr': 'Français',
};

/// The surveys of the library, and one of this app.
const catalog = SurveyCatalog([...CarpSurveys.all, MoodSurvey()]);

class ExampleApp extends StatefulWidget {
  const ExampleApp({super.key});

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  var _language = 'en';

  /// Loads the texts of this app, and the ones of the library for everything
  /// the app does not translate itself.
  ///
  /// In a CARP study, also add the loader which downloads the translations.
  final _texts = RPLocalizationsDelegate(
    loaders: [
      SurveyLocalizationLoader(
        surveys: catalog.surveys,
        appLoaders: const [AssetLocalizationLoader()],
      ),
    ],
  );

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'CARP Surveys',
    theme: ThemeData(colorSchemeSeed: const Color(0xFF006398)),
    locale: Locale(_language),
    supportedLocales: [for (final code in languages.keys) Locale(code)],
    localizationsDelegates: [_texts, ...GlobalMaterialLocalizations.delegates],
    home: CatalogPage(
      language: _language,
      onLanguageChanged: (language) => setState(() => _language = language),
    ),
  );
}
