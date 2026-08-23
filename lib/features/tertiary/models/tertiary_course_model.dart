enum TertiaryGrade {
  a(label: 'A', point: 4.0, range: '80 - 100%', remark: 'Excellent'),
  bPlus(label: 'B+', point: 3.5, range: '75 - 79%', remark: 'Very Good'),
  b(label: 'B', point: 3.0, range: '70 - 74%', remark: 'Good'),
  cPlus(label: 'C+', point: 2.5, range: '65 - 69%', remark: 'Fairly Good'),
  c(label: 'C', point: 2.0, range: '60 - 64%', remark: 'Pass'),
  dPlus(label: 'D+', point: 1.5, range: '55 - 59%', remark: 'Weak Pass'),
  d(label: 'D', point: 1.0, range: '50 - 54%', remark: 'Marginal Pass'),
  f(label: 'F', point: 0.0, range: '0 - 49%', remark: 'Fail');

  final String label;
  final double point;
  final String range;
  final String remark;

  const TertiaryGrade({
    required this.label,
    required this.point,
    required this.range,
    required this.remark,
  });

  static TertiaryGrade fromScore(double score) {
    if (score >= 80) return TertiaryGrade.a;
    if (score >= 75) return TertiaryGrade.bPlus;
    if (score >= 70) return TertiaryGrade.b;
    if (score >= 65) return TertiaryGrade.cPlus;
    if (score >= 60) return TertiaryGrade.c;
    if (score >= 55) return TertiaryGrade.dPlus;
    if (score >= 50) return TertiaryGrade.d;
    return TertiaryGrade.f;
  }
}

class TertiaryCourse {
  final String id;
  final String code; // e.g. "CSCD 306"
  final String title; // e.g. "Software Engineering Principles"
  final int credits; // e.g. 3
  final int level; // 100, 200, 300, 400
  final int semester; // 1 or 2
  final bool isCore;
  final bool isRegistered;
  final String lecturer;
  final String venue;
  final String scheduleTime;
  final String department;
  final String description;

  const TertiaryCourse({
    required this.id,
    required this.code,
    required this.title,
    required this.credits,
    required this.level,
    required this.semester,
    required this.isCore,
    this.isRegistered = false,
    required this.lecturer,
    required this.venue,
    required this.scheduleTime,
    this.department = 'Computer Science',
    this.description = '',
  });

  TertiaryCourse copyWith({
    String? id,
    String? code,
    String? title,
    int? credits,
    int? level,
    int? semester,
    bool? isCore,
    bool? isRegistered,
    String? lecturer,
    String? venue,
    String? scheduleTime,
    String? department,
    String? description,
  }) {
    return TertiaryCourse(
      id: id ?? this.id,
      code: code ?? this.code,
      title: title ?? this.title,
      credits: credits ?? this.credits,
      level: level ?? this.level,
      semester: semester ?? this.semester,
      isCore: isCore ?? this.isCore,
      isRegistered: isRegistered ?? this.isRegistered,
      lecturer: lecturer ?? this.lecturer,
      venue: venue ?? this.venue,
      scheduleTime: scheduleTime ?? this.scheduleTime,
      department: department ?? this.department,
      description: description ?? this.description,
    );
  }
}

class CompletedCourse {
  final String code;
  final String title;
  final int credits;
  final double score;
  final TertiaryGrade grade;

  const CompletedCourse({
    required this.code,
    required this.title,
    required this.credits,
    required this.score,
    required this.grade,
  });

  double get gradePointTotal => credits * grade.point;
}

class SemesterTranscript {
  final String semesterLabel; // e.g. "Level 300 - Semester 1"
  final String academicYear; // "2025/2026"
  final double semesterGpa; // e.g. 3.85
  final int creditsTaken;
  final int creditsPassed;
  final List<CompletedCourse> courses;

  const SemesterTranscript({
    required this.semesterLabel,
    required this.academicYear,
    required this.semesterGpa,
    required this.creditsTaken,
    required this.creditsPassed,
    required this.courses,
  });
}

class TertiaryGradingHelper {
  static String getDegreeClassification(double cgpa) {
    if (cgpa >= 3.60) return 'First Class Honours';
    if (cgpa >= 3.00) return 'Second Class Honours (Upper Division)';
    if (cgpa >= 2.00) return 'Second Class Honours (Lower Division)';
    if (cgpa >= 1.50) return 'Third Class Honours';
    if (cgpa >= 1.00) return 'Pass';
    return 'Fail';
  }
}
