import 'dart:convert';
import 'dart:io';

import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:research_package/research_package.dart';

/// The folder with the translations of this package.
const translationsFolder = 'assets/translations';

/// The languages there is a translation file for in [folder].
Set<String> languagesIn(String folder) => {
  for (final file in Directory('$translationsFolder/$folder').listSync())
    file.uri.pathSegments.last.replaceAll('.json', ''),
};

/// The texts in a translation file, by dot-separated path.
Map<String, String> textsIn(String folder, String language) =>
    AssetLocalizations.flatten(
      jsonDecode(
            File(
              '$translationsFolder/$folder/$language.json',
            ).readAsStringSync(),
          )
          as Map<String, dynamic>,
    );

/// The translation keys used anywhere in [json].
Set<String> keysUsedIn(Object? json) => switch (json) {
  String() when json.startsWith('${Survey.translationNamespace}.') => {json},
  Map() => {for (final value in json.values) ...keysUsedIn(value)},
  List() => {for (final value in json) ...keysUsedIn(value)},
  _ => const {},
};
