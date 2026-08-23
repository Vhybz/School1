import 'package:flutter_test/flutter_test.dart';
import 'package:fullstack_mobile/core/utils/wassce_grading.dart';

void main() {
  group('WASSCE 9-Point Grading Calculation Tests', () {
    test('Score mapping correctly assigns A1 to F9 grades', () {
      expect(WassceGradingHelper.fromScore(85.0), WassceGrade.a1);
      expect(WassceGradingHelper.fromScore(76.0), WassceGrade.b2);
      expect(WassceGradingHelper.fromScore(72.0), WassceGrade.b3);
      expect(WassceGradingHelper.fromScore(67.0), WassceGrade.c4);
      expect(WassceGradingHelper.fromScore(62.0), WassceGrade.c5);
      expect(WassceGradingHelper.fromScore(57.0), WassceGrade.c6);
      expect(WassceGradingHelper.fromScore(52.0), WassceGrade.d7);
      expect(WassceGradingHelper.fromScore(46.0), WassceGrade.e8);
      expect(WassceGradingHelper.fromScore(35.0), WassceGrade.f9);
    });

    test('Best 6 Aggregate calculates top 3 Core + top 3 Electives', () {
      final coreGrades = [
        WassceGrade.a1, // 1
        WassceGrade.a1, // 1
        WassceGrade.a1, // 1
        WassceGrade.b2, // 2
      ];

      final electiveGrades = [
        WassceGrade.a1, // 1
        WassceGrade.a1, // 1
        WassceGrade.b2, // 2
        WassceGrade.b2, // 2
      ];

      final aggregate = WassceGradingHelper.calculateBest6Aggregate(
        coreGrades: coreGrades,
        electiveGrades: electiveGrades,
      );

      // (1 + 1 + 1) + (1 + 1 + 2) = 3 + 4 = 7
      expect(aggregate, 7);
      expect(WassceGradingHelper.getAggregateInterpretation(aggregate), 'Distinction (Top 1%)');
    });
  });
}
