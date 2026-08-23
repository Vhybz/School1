import 'package:flutter/material.dart';

enum WassceGrade {
  a1(label: 'A1', value: 1, interpretation: 'Excellent', minScore: 80, color: Color(0xFF10B981)),
  b2(label: 'B2', value: 2, interpretation: 'Very Good', minScore: 75, color: Color(0xFF059669)),
  b3(label: 'B3', value: 3, interpretation: 'Good', minScore: 70, color: Color(0xFF0D9488)),
  c4(label: 'C4', value: 4, interpretation: 'Credit', minScore: 65, color: Color(0xFF3B82F6)),
  c5(label: 'C5', value: 5, interpretation: 'Credit', minScore: 60, color: Color(0xFF6366F1)),
  c6(label: 'C6', value: 6, interpretation: 'Credit', minScore: 55, color: Color(0xFF8B5CF6)),
  d7(label: 'D7', value: 7, interpretation: 'Pass', minScore: 50, color: Color(0xFFF59E0B)),
  e8(label: 'E8', value: 8, interpretation: 'Pass', minScore: 45, color: Color(0xFFF97316)),
  f9(label: 'F9', value: 9, interpretation: 'Fail', minScore: 0, color: Color(0xFFEF4444));

  final String label;
  final int value;
  final String interpretation;
  final double minScore;
  final Color color;

  const WassceGrade({
    required this.label,
    required this.value,
    required this.interpretation,
    required this.minScore,
    required this.color,
  });

  static WassceGrade fromScore(double score) {
    if (score >= 80) return WassceGrade.a1;
    if (score >= 75) return WassceGrade.b2;
    if (score >= 70) return WassceGrade.b3;
    if (score >= 65) return WassceGrade.c4;
    if (score >= 60) return WassceGrade.c5;
    if (score >= 55) return WassceGrade.c6;
    if (score >= 50) return WassceGrade.d7;
    if (score >= 45) return WassceGrade.e8;
    return WassceGrade.f9;
  }
}

class WassceGradingHelper {
  static WassceGrade fromScore(double score) => WassceGrade.fromScore(score);

  /// Calculate aggregate for top 3 core + top 3 elective subjects (Best 6 aggregate)
  static int calculateBest6Aggregate({
    required List<WassceGrade> coreGrades,
    required List<WassceGrade> electiveGrades,
  }) {
    final sortedCores = List<WassceGrade>.from(coreGrades)..sort((a, b) => a.value.compareTo(b.value));
    final sortedElectives = List<WassceGrade>.from(electiveGrades)..sort((a, b) => a.value.compareTo(b.value));

    final top3Cores = sortedCores.take(3);
    final top3Electives = sortedElectives.take(3);

    final sumCores = top3Cores.fold<int>(0, (sum, g) => sum + g.value);
    final sumElectives = top3Electives.fold<int>(0, (sum, g) => sum + g.value);

    return sumCores + sumElectives;
  }

  static String getAggregateInterpretation(int aggregate) {
    if (aggregate <= 8) return 'Distinction (Top 1%)';
    if (aggregate <= 15) return 'Excellent Performance';
    if (aggregate <= 24) return 'Good University Qualifier';
    if (aggregate <= 30) return 'Satisfactory';
    return 'Needs Improvement';
  }
}
