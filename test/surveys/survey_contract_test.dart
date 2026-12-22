import 'dart:convert';
import 'dart:io';

import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:research_package/research_package.dart';

import '../support/files.dart';
import '../support/results.dart';

/// What has to be true for every survey in the library.
void main() {
  setUpAll(ResearchPackage.ensureInitialized);

  for (final survey in CarpSurveys.all) {
    group(survey.id, () {
      final metadata = survey.metadata;

      test('is in the folder of its home category', () {
        expect(survey.id, matches(RegExp(r'^[a-z][a-z0-9_]*$')));
        final file =
            'lib/src/surveys/${metadata.category.id}/${survey.id}_survey.dart';
        expect(File(file).existsSync(), isTrue, reason: 'Missing $file');
        expect(metadata.sharedCategories, isNot(contains(metadata.category)));
      });

      test('says where it comes from and how it can be used', () {
        expect(metadata.references, isNotEmpty);
        expect(metadata.license.name, isNotEmpty);
        expect(metadata.license.attribution, isNotEmpty);
        expect(metadata.minutesToComplete, greaterThan(0));
        expect(metadata.expire, greaterThan(Duration.zero));
      });

      test('has unique step identifiers which start with its id', () {
        final task = survey.createTask();
        final ids = [
          for (final step in task.steps) ...[
            step.identifier,
            if (step is RPFormStep)
              for (final question in step.questions) question.identifier,
          ],
        ];
        expect(task.identifier, survey.id);
        expect(ids.toSet(), hasLength(ids.length));
        expect(ids, everyElement(startsWith('${survey.id}_')));
      });

      test('has different values for all answers to a question', () {
        for (final step in survey.createTask().questions) {
          if (step.answerFormat case final RPChoiceAnswerFormat format) {
            final values = format.choices.map((choice) => choice.value);
            expect(values.toSet(), hasLength(values.length));
          }
        }
      });

      test('only jumps to steps which exist', () {
        final task = survey.createTask();
        if (task is! RPNavigableOrderedTask) return;
        final ids = task.steps.map((step) => step.identifier);
        task.stepNavigationRules.forEach((trigger, rule) {
          expect(ids, contains(trigger));
          expect(ids, containsAll((rule as RPStepJumpRule).answerMap.values));
        });
      });

      test('has an introduction and a closing page with a text', () {
        final steps = survey.createTask().steps;
        expect(steps.first, isA<RPInstructionStep>());
        expect(steps.last, isA<RPCompletionStep>());
        expect(steps.first.text, isNotNull);
        expect(steps.last.text, isNotNull);
      });

      test('creates a new task every time', () {
        expect(survey.createTask(), isNot(same(survey.createTask())));
      });

      test('is the same after being stored as JSON', () {
        final json = jsonEncode(survey.createTask().toJson());
        final task = RPTask.fromJson(jsonDecode(json) as Map<String, dynamic>);
        expect(jsonEncode(task.toJson()), json);
      });

      test('uses every text in its translation file, and no others', () {
        final own = '${Survey.translationNamespace}.${survey.id}.';
        final used = {
          survey.title,
          survey.description,
          ...keysUsedIn(survey.createTask().toJson()),
        }.where((key) => key.startsWith(own));
        final available = textsIn(survey.id, 'en').keys.map((k) => '$own$k');
        expect(used.toSet(), available.toSet());
      });

      test('has no scores without answers', () {
        final score = survey.score(resultOf(survey, {}));
        expect(score?.scales ?? {}, isEmpty);
      });
    });
  }
}
