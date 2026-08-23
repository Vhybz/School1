import '../../../core/utils/wassce_grading.dart';
import '../../auth/models/user_model.dart';

class SubjectScore {
  final String code;
  final String name;
  final bool isCore;
  final double sbaScore; // 30%
  final double examScore; // 70%
  final double totalScore; // 100%
  final WassceGrade wassceGrade;
  final String teacherRemarks;

  const SubjectScore({
    required this.code,
    required this.name,
    required this.isCore,
    required this.sbaScore,
    required this.examScore,
    required this.totalScore,
    required this.wassceGrade,
    required this.teacherRemarks,
  });
}

class AffectiveTrait {
  final String title;
  final double rating; // 1.0 to 5.0
  final String remark;

  const AffectiveTrait({
    required this.title,
    required this.rating,
    required this.remark,
  });
}

class ReportCard {
  final String id;
  final String studentId;
  final String studentName;
  final String indexNumber;
  final String className;
  final SchoolTier tier;
  final String academicYear;
  final String term;
  final String houseName;
  final int classPosition;
  final int totalStudentsInClass;
  final double termGpa;
  final int? wassceAggregate;
  final List<SubjectScore> subjects;
  final List<AffectiveTrait>? affectiveTraits; // For Primary and JHS
  final String classTeacherRemarks;
  final String? housemasterRemarks; // For SHS
  final String headmasterRemarks;
  final String nextTermBegins;
  final bool isApproved;

  const ReportCard({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.indexNumber,
    required this.className,
    required this.tier,
    required this.academicYear,
    required this.term,
    required this.houseName,
    required this.classPosition,
    required this.totalStudentsInClass,
    required this.termGpa,
    this.wassceAggregate,
    required this.subjects,
    this.affectiveTraits,
    required this.classTeacherRemarks,
    this.housemasterRemarks,
    required this.headmasterRemarks,
    required this.nextTermBegins,
    this.isApproved = true,
  });

  bool get isShs => tier == SchoolTier.shs;
  bool get isJhs => tier == SchoolTier.jhs;
  bool get isPrimary => tier == SchoolTier.primary;
}
