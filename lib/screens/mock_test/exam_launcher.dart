import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/exam_type.dart';
import '../../providers/mock_test_provider.dart';
import '../../providers/settings_provider.dart';
import '../../services/question_repository.dart';
import '../../utils/constants.dart';
import 'mock_test_quiz_screen.dart';

/// Builds a question set for [type] and opens the timed exam screen.
///
/// Non-Pro and Quick exams follow the user's vehicle choice. Professional and
/// CDE exams draw from the full bank, like the real tests.
void launchExam(BuildContext context, ExamType type) {
  final settings = context.read<SettingsProvider>();
  QuestionRepository repository;
  try {
    repository = context.read<QuestionRepository>();
  } catch (_) {
    repository = QuestionRepository();
  }

  final vehicle = (type == ExamType.nonPro || type == ExamType.quick)
      ? settings.vehicleType
      : AppVehicleTypes.both;

  final questions = repository.getRandomQuestions(
    count: type.itemCount,
    vehicleType: vehicle,
  );

  if (questions.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('No questions available.')),
    );
    return;
  }

  context.read<MockTestProvider>().startMockTest(
        questions: questions,
        vehicleType: vehicle,
        durationSeconds: type.minutes * 60,
        examType: type.id,
        passPercent: type.passPercent,
      );

  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const MockTestQuizScreen()),
  );
}
