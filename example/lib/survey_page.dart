import 'package:carp_surveys_library_package/carp_surveys_library_package.dart';
import 'package:flutter/material.dart';
import 'package:research_package/research_package.dart';

/// Shows [survey], and its scores when it is filled in.
class SurveyPage extends StatefulWidget {
  const SurveyPage({super.key, required this.survey});

  final Survey survey;

  @override
  State<SurveyPage> createState() => _SurveyPageState();
}

class _SurveyPageState extends State<SurveyPage> {
  late final _task = widget.survey.createTask();

  @override
  Widget build(BuildContext context) =>
      RPUITask(task: _task, onSubmit: _showScores);

  /// A real study would upload the result here.
  ///
  /// Research Package closes this page when the survey is done, so the scores
  /// are shown in the scaffold below it.
  void _showScores(RPTaskResult result) {
    final score = widget.survey.score(result);
    final text = score == null
        ? 'This survey has no scores.'
        : [
            for (final MapEntry(key: scale, value: score)
                in score.scales.entries)
              '$scale: $score',
          ].join('\n');
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }
}
