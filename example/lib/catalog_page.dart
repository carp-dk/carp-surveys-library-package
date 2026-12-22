import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter/material.dart';
import 'package:research_package/research_package.dart';

import 'main.dart';
import 'survey_page.dart';

/// All surveys, by category.
class CatalogPage extends StatelessWidget {
  const CatalogPage({
    super.key,
    required this.language,
    required this.onLanguageChanged,
  });

  final String language;
  final ValueChanged<String> onLanguageChanged;

  @override
  Widget build(BuildContext context) {
    final texts = RPLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(texts?.translate('app.title') ?? 'Surveys'),
        actions: [
          DropdownButton<String>(
            value: language,
            underline: const SizedBox.shrink(),
            items: [
              for (final MapEntry(key: code, value: name) in languages.entries)
                DropdownMenuItem(value: code, child: Text(name)),
            ],
            onChanged: (code) => onLanguageChanged(code ?? language),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: ListView(
        children: [
          for (final category in catalog.categories) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: Text(
                category.label,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            for (final survey in catalog.inCategory(category))
              _SurveyTile(survey: survey, language: language),
          ],
        ],
      ),
    );
  }
}

class _SurveyTile extends StatelessWidget {
  const _SurveyTile({required this.survey, required this.language});

  final Survey survey;
  final String language;

  @override
  Widget build(BuildContext context) {
    final texts = RPLocalizations.of(context);
    final translated = catalog.availableIn(language).contains(survey);
    return ListTile(
      title: Text(texts?.translate(survey.title) ?? survey.title),
      subtitle: Text(
        texts?.translate(survey.description) ?? survey.description,
      ),
      trailing: translated ? null : const Chip(label: Text('English only')),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => SurveyPage(survey: survey)),
      ),
    );
  }
}
