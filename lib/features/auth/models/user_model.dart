enum UserRole {
  admin(label: 'Headmaster / Admin', badgeText: 'ADMIN'),
  teacher(label: 'Subject Master', badgeText: 'TEACHER'),
  parent(label: 'Parent / Guardian', badgeText: 'PARENT'),
  shsStudent(label: 'SHS Student', badgeText: 'SHS STUDENT'),
  undergradStudent(label: 'Undergrad Student', badgeText: 'UNDERGRAD');

  final String label;
  final String badgeText;
  const UserRole({required this.label, required this.badgeText});
}

enum SchoolTier {
  primary(label: 'Basic / Primary', code: 'BASIC'),
  jhs(label: 'Junior High School', code: 'JHS'),
  shs(label: 'Senior High School', code: 'SHS'),
  tertiary(label: 'University / Tertiary', code: 'TERTIARY');

  final String label;
  final String code;
  const SchoolTier({required this.label, required this.code});
}

class EnrolledChild {
  final String id;
  final String name;
  final String className;
  final SchoolTier tier;
  final String avatarUrl;
  final String indexNumber;
  final String house;
  final double termGpa;
  final int classPosition;
  final int totalStudents;
  final double attendanceRate;
  final double feeOutstanding;

  const EnrolledChild({
    required this.id,
    required this.name,
    required this.className,
    required this.tier,
    required this.avatarUrl,
    required this.indexNumber,
    required this.house,
    required this.termGpa,
    required this.classPosition,
    required this.totalStudents,
    required this.attendanceRate,
    required this.feeOutstanding,
  });

  bool get isShs => tier == SchoolTier.shs;
  bool get isJhs => tier == SchoolTier.jhs;
  bool get isPrimary => tier == SchoolTier.primary;
  bool get isTertiary => tier == SchoolTier.tertiary;
}

class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final UserRole role;
  final String avatarUrl;
  final String schoolName;
  final String campus;

  // Role-specific fields
  final String? designation; // e.g. "Headmaster", "Head of Science Dept"
  final List<String>? subjects; // For teachers
  final String? assignedClass; // For teachers or students

  // Student specific (SHS & Tertiary)
  final SchoolTier? studentTier;
  final String? shsProgram; // e.g. "General Science"
  final String? indexNumber;
  final String? houseName;
  final String? currentSemester;

  // Tertiary / Undergrad Specific
  final String? academicLevel; // e.g. "Level 300"
  final String? degreeProgramme; // e.g. "BSc Computer Science"
  final String? facultyName; // e.g. "College of Basic & Applied Sciences"
  final double? cgpa; // e.g. 3.84
  final String? hallOfResidence; // e.g. "Commonwealth Hall"
  final int? creditsRegistered; // e.g. 15
  final int? maxCreditsAllowed; // e.g. 21

  // Parent specific
  final List<EnrolledChild>? children;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.avatarUrl,
    this.schoolName = 'CLIFF ROYAL ACADEMY & SENIOR HIGH',
    this.campus = 'Airport Hills Campus & Mmeredane Annex',
    this.designation,
    this.subjects,
    this.assignedClass,
    this.studentTier,
    this.shsProgram,
    this.indexNumber,
    this.houseName,
    this.currentSemester,
    this.academicLevel,
    this.degreeProgramme,
    this.facultyName,
    this.cgpa,
    this.hallOfResidence,
    this.creditsRegistered,
    this.maxCreditsAllowed,
    this.children,
  });

  bool get isAdmin => role == UserRole.admin;
  bool get isTeacher => role == UserRole.teacher;
  bool get isParent => role == UserRole.parent;
  bool get isShsStudent => role == UserRole.shsStudent;
  bool get isUndergradStudent => role == UserRole.undergradStudent;

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    UserRole? role,
    String? avatarUrl,
    String? schoolName,
    String? campus,
    String? designation,
    List<String>? subjects,
    String? assignedClass,
    SchoolTier? studentTier,
    String? shsProgram,
    String? indexNumber,
    String? houseName,
    String? currentSemester,
    String? academicLevel,
    String? degreeProgramme,
    String? facultyName,
    double? cgpa,
    String? hallOfResidence,
    int? creditsRegistered,
    int? maxCreditsAllowed,
    List<EnrolledChild>? children,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      schoolName: schoolName ?? this.schoolName,
      campus: campus ?? this.campus,
      designation: designation ?? this.designation,
      subjects: subjects ?? this.subjects,
      assignedClass: assignedClass ?? this.assignedClass,
      studentTier: studentTier ?? this.studentTier,
      shsProgram: shsProgram ?? this.shsProgram,
      indexNumber: indexNumber ?? this.indexNumber,
      houseName: houseName ?? this.houseName,
      currentSemester: currentSemester ?? this.currentSemester,
      academicLevel: academicLevel ?? this.academicLevel,
      degreeProgramme: degreeProgramme ?? this.degreeProgramme,
      facultyName: facultyName ?? this.facultyName,
      cgpa: cgpa ?? this.cgpa,
      hallOfResidence: hallOfResidence ?? this.hallOfResidence,
      creditsRegistered: creditsRegistered ?? this.creditsRegistered,
      maxCreditsAllowed: maxCreditsAllowed ?? this.maxCreditsAllowed,
      children: children ?? this.children,
    );
  }
}
