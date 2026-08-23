import 'package:flutter_test/flutter_test.dart';
import 'package:fullstack_mobile/features/tertiary/models/tertiary_course_model.dart';
import 'package:fullstack_mobile/features/tertiary/providers/tertiary_academic_provider.dart';

void main() {
  group('University & Tertiary Grading Tests (4.0 Scale)', () {
    test('Scores correctly map to Tertiary 4.0 Grades', () {
      expect(TertiaryGrade.fromScore(92.0), equals(TertiaryGrade.a));
      expect(TertiaryGrade.fromScore(80.0), equals(TertiaryGrade.a));
      expect(TertiaryGrade.fromScore(78.5), equals(TertiaryGrade.bPlus));
      expect(TertiaryGrade.fromScore(72.0), equals(TertiaryGrade.b));
      expect(TertiaryGrade.fromScore(67.0), equals(TertiaryGrade.cPlus));
      expect(TertiaryGrade.fromScore(61.0), equals(TertiaryGrade.c));
      expect(TertiaryGrade.fromScore(56.0), equals(TertiaryGrade.dPlus));
      expect(TertiaryGrade.fromScore(51.0), equals(TertiaryGrade.d));
      expect(TertiaryGrade.fromScore(42.0), equals(TertiaryGrade.f));
    });

    test('Degree Classifications map correctly from CGPA', () {
      expect(TertiaryGradingHelper.getDegreeClassification(3.84), equals('First Class Honours'));
      expect(TertiaryGradingHelper.getDegreeClassification(3.60), equals('First Class Honours'));
      expect(TertiaryGradingHelper.getDegreeClassification(3.45), equals('Second Class Honours (Upper Division)'));
      expect(TertiaryGradingHelper.getDegreeClassification(2.75), equals('Second Class Honours (Lower Division)'));
      expect(TertiaryGradingHelper.getDegreeClassification(1.80), equals('Third Class Honours'));
      expect(TertiaryGradingHelper.getDegreeClassification(1.20), equals('Pass'));
      expect(TertiaryGradingHelper.getDegreeClassification(0.80), equals('Fail'));
    });

    test('Completed course calculates grade point total correctly', () {
      const courseA = CompletedCourse(
        code: 'CSCD 306',
        title: 'Software Engineering',
        credits: 3,
        score: 88.0,
        grade: TertiaryGrade.a, // 4.0
      );
      expect(courseA.gradePointTotal, equals(12.0));

      const courseBPlus = CompletedCourse(
        code: 'CSCD 304',
        title: 'Computer Networks',
        credits: 3,
        score: 77.0,
        grade: TertiaryGrade.bPlus, // 3.5
      );
      expect(courseBPlus.gradePointTotal, equals(10.5));
    });

    test('TertiaryAcademicNotifier enforces 15-21 credit limit', () {
      final notifier = TertiaryAcademicNotifier();

      // Initial registered credits is 15
      expect(notifier.state.totalRegisteredCredits, equals(15));

      // Attempting to drop below 15 credits fails
      final dropResult = notifier.dropCourse('course-306');
      expect(dropResult, isFalse);
      expect(notifier.state.totalRegisteredCredits, equals(15));

      // Adding course-316 (3 credits) increases to 18
      final add1 = notifier.addCourse('course-316');
      expect(add1, isTrue);
      expect(notifier.state.totalRegisteredCredits, equals(18));

      // Adding course-318 (3 credits) increases to 21
      final add2 = notifier.addCourse('course-318');
      expect(add2, isTrue);
      expect(notifier.state.totalRegisteredCredits, equals(21));

      // Adding beyond 21 credits fails
      final add3 = notifier.addCourse('course-403');
      expect(add3, isFalse);
      expect(notifier.state.totalRegisteredCredits, equals(21));
    });
  });
}
