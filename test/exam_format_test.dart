import 'package:flutter_test/flutter_test.dart';
import 'package:lto_exam_coach/data/questions_data.dart';
import 'package:lto_exam_coach/data/questions_filipino.dart';
import 'package:lto_exam_coach/models/exam_type.dart';
import 'package:lto_exam_coach/models/mock_test_result.dart';

void main() {
  group('Real LTO exam formats', () {
    test('Non-Pro is 40 items, pass 30 (75%)', () {
      expect(ExamType.nonPro.itemCount, 40);
      expect(ExamType.nonPro.passingScore, 30);
      expect(ExamType.nonPro.passPercent, 75);
    });

    test('Professional is 60 items, pass 45 (75%)', () {
      expect(ExamType.pro.itemCount, 60);
      expect(ExamType.pro.passingScore, 45);
      expect(ExamType.pro.passPercent, 75);
    });

    test('CDE renewal is 25 items, pass 20 (80%)', () {
      expect(ExamType.cde.itemCount, 25);
      expect(ExamType.cde.passingScore, 20);
      expect(ExamType.cde.passPercent, 80);
    });

    test('Exam goals map to the right exam', () {
      expect(ExamType.forGoal('nonpro'), ExamType.nonPro);
      expect(ExamType.forGoal('pro'), ExamType.pro);
      expect(ExamType.forGoal('renewal'), ExamType.cde);
      expect(ExamType.fromId('cde'), ExamType.cde);
    });

    test('Results use the pass mark of their exam', () {
      final pass = MockTestResult(
        id: 'a',
        timestamp: DateTime(2026),
        vehicleType: 'both',
        questionCount: 40,
        correctCount: 30,
        incorrectCount: 10,
        unansweredCount: 0,
        percentage: 75.0,
        timeUsedSeconds: 100,
        categoryPerformance: const {},
        examType: 'nonpro',
        passPercent: 75.0,
      );
      expect(pass.isPassed, isTrue);

      final restored = MockTestResult.fromJson(pass.toJson());
      expect(restored.examType, 'nonpro');
      expect(restored.passPercent, 75.0);
      expect(restored.isPassed, isTrue);
    });

    test('Legacy results without a pass mark keep the old 80% rule', () {
      final legacy = MockTestResult.fromMap({
        'id': 'old',
        'questionCount': 20,
        'correctCount': 15,
        'percentage': 75.0,
      });
      expect(legacy.passPercent, 80.0);
      expect(legacy.isPassed, isFalse);
    });
  });

  group('Tagalog coverage', () {
    test('Every question has a complete Tagalog translation', () {
      for (final q in QuestionsData.allQuestions) {
        final fil = QuestionsFilipinoData.translations[q.id];
        expect(fil, isNotNull, reason: 'Missing Tagalog for ${q.id}');
        expect(fil!.question.trim(), isNotEmpty);
        expect(fil.options.length, 4, reason: '${q.id} options');
        expect(fil.explanation.trim(), isNotEmpty);
      }
    });
  });
}
