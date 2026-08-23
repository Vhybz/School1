import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/tertiary_course_model.dart';

final List<TertiaryCourse> _initialUniversityCourses = [
  // Level 300 - Current Semester (Semester 2)
  const TertiaryCourse(
    id: 'course-306',
    code: 'CSCD 306',
    title: 'Software Engineering Principles',
    credits: 3,
    level: 300,
    semester: 2,
    isCore: true,
    isRegistered: true,
    lecturer: 'Prof. K. Agyepong',
    venue: 'Cedi Conference Centre (Auditorium 2)',
    scheduleTime: 'Wed & Fri 10:30 AM - 12:30 PM',
    description: 'Design patterns, CI/CD, agile methodologies, UML modelling, and software architecture.',
  ),
  const TertiaryCourse(
    id: 'course-302',
    code: 'CSCD 302',
    title: 'Database Management Systems II',
    credits: 3,
    level: 300,
    semester: 2,
    isCore: true,
    isRegistered: true,
    lecturer: 'Dr. Evelyn Mensah',
    venue: 'Department Lab 3 (CS Dept)',
    scheduleTime: 'Mon & Wed 08:30 AM - 10:30 AM',
    description: 'Relational algebra, query optimization, indexing, distributed transactions, and PostgreSQL concurrency.',
  ),
  const TertiaryCourse(
    id: 'course-304',
    code: 'CSCD 304',
    title: 'Computer Networks & Distributed IoT',
    credits: 3,
    level: 300,
    semester: 2,
    isCore: true,
    isRegistered: true,
    lecturer: 'Dr. Michael Boateng',
    venue: 'NNB Auditorium 1',
    scheduleTime: 'Tue & Thu 11:30 AM - 01:30 PM',
    description: 'TCP/IP socket architecture, routing protocols, wireless sensor networks, and edge IoT deployment.',
  ),
  const TertiaryCourse(
    id: 'course-312',
    code: 'CSCD 312',
    title: 'Mobile Application Engineering (Flutter & Dart)',
    credits: 3,
    level: 300,
    semester: 2,
    isCore: false,
    isRegistered: true,
    lecturer: 'Mr. Emmanuel Osei-Tutu',
    venue: 'Software Innovation Lab 1',
    scheduleTime: 'Thu 02:30 PM - 05:30 PM',
    description: 'Cross-platform reactive UI, state management, REST/GraphQL clients, and offline database persistence.',
  ),
  const TertiaryCourse(
    id: 'course-314',
    code: 'MATH 358',
    title: 'Computational Numerical Methods',
    credits: 3,
    level: 300,
    semester: 2,
    isCore: true,
    isRegistered: true,
    lecturer: 'Prof. S. K. Amponsah',
    venue: 'Mathematics Dept Hall 1',
    scheduleTime: 'Tue 07:30 AM - 09:30 AM',
    description: 'Numerical linear algebra, differential equations, Fourier transforms, and MATLAB/Python simulations.',
  ),

  // Level 300 Electives (Available for Registration)
  const TertiaryCourse(
    id: 'course-316',
    code: 'CSCD 316',
    title: 'Artificial Intelligence & Neural Networks',
    credits: 3,
    level: 300,
    semester: 2,
    isCore: false,
    isRegistered: false,
    lecturer: 'Dr. Farida Alhassan',
    venue: 'AI Research Hub (Computer Science)',
    scheduleTime: 'Fri 02:30 PM - 05:30 PM',
    description: 'Heuristic search, reinforcement learning, backpropagation, and transformer attention mechanisms.',
  ),
  const TertiaryCourse(
    id: 'course-318',
    code: 'CSCD 318',
    title: 'Cloud Infrastructure & DevOps (AWS / Docker)',
    credits: 3,
    level: 300,
    semester: 2,
    isCore: false,
    isRegistered: false,
    lecturer: 'Ing. Stephen Ansah',
    venue: 'Cloud Computing Center Room 4',
    scheduleTime: 'Mon 02:30 PM - 05:30 PM',
    description: 'Microservices, Docker containerization, Kubernetes orchestration, and terraform infrastructure.',
  ),

  // Level 400 Preview Courses
  const TertiaryCourse(
    id: 'course-401',
    code: 'CSCD 400',
    title: 'Undergraduate Capstone Research Project I',
    credits: 3,
    level: 400,
    semester: 1,
    isCore: true,
    isRegistered: false,
    lecturer: 'Departmental Faculty Board',
    venue: 'Computer Science Department',
    scheduleTime: 'By Supervisor Allocation',
    description: 'Independent supervised empirical thesis and software engineering deliverable.',
  ),
  const TertiaryCourse(
    id: 'course-403',
    code: 'CSCD 407',
    title: 'Cybersecurity, Cryptography & Forensics',
    credits: 3,
    level: 400,
    semester: 1,
    isCore: false,
    isRegistered: false,
    lecturer: 'Dr. Yaw Asare',
    venue: 'Information Security Lab',
    scheduleTime: 'Mon & Wed 01:30 PM - 03:30 PM',
    description: 'Public key infrastructure, AES/RSA algorithms, network pen-testing, and digital forensic pipelines.',
  ),

  // Level 200 Foundation Courses
  const TertiaryCourse(
    id: 'course-201',
    code: 'CSCD 202',
    title: 'Data Structures & Algorithms',
    credits: 3,
    level: 200,
    semester: 2,
    isCore: true,
    isRegistered: false,
    lecturer: 'Dr. Joseph Adjei',
    venue: 'Science Lecture Theatre (SLT)',
    scheduleTime: 'Wed & Fri 07:30 AM - 09:30 AM',
    description: 'Asymptotic complexity, trees, graphs, dynamic programming, and greedy algorithms in C++.',
  ),
  const TertiaryCourse(
    id: 'course-203',
    code: 'CSCD 206',
    title: 'Object-Oriented Programming (Java & Spring)',
    credits: 3,
    level: 200,
    semester: 2,
    isCore: true,
    isRegistered: false,
    lecturer: 'Mrs. Rebecca Quarshie',
    venue: 'CS Dept Lab 1',
    scheduleTime: 'Tue & Thu 03:30 PM - 05:30 PM',
    description: 'Polymorphism, abstraction, generics, JVM garbage collection, and Spring Boot enterprise APIs.',
  ),

  // Level 100 Foundation
  const TertiaryCourse(
    id: 'course-101',
    code: 'CSCD 102',
    title: 'Programming Fundamentals (Python / C)',
    credits: 3,
    level: 100,
    semester: 2,
    isCore: true,
    isRegistered: false,
    lecturer: 'Mr. Kofi Antwi',
    venue: 'Great Hall Annex B',
    scheduleTime: 'Mon & Thu 09:30 AM - 11:30 AM',
    description: 'Control flow, pointers, memory allocation, recursion, and procedural software design.',
  ),
];

final List<SemesterTranscript> _transcriptHistory = [
  const SemesterTranscript(
    semesterLabel: 'Level 300 - First Semester',
    academicYear: '2025/2026',
    semesterGpa: 3.85,
    creditsTaken: 18,
    creditsPassed: 18,
    courses: [
      CompletedCourse(code: 'CSCD 301', title: 'Object-Oriented Design & UML', credits: 3, score: 86.0, grade: TertiaryGrade.a),
      CompletedCourse(code: 'CSCD 303', title: 'Database Systems Fundamentals', credits: 3, score: 88.5, grade: TertiaryGrade.a),
      CompletedCourse(code: 'CSCD 305', title: 'Operating Systems Internals', credits: 3, score: 81.0, grade: TertiaryGrade.a),
      CompletedCourse(code: 'CSCD 307', title: 'Data Communications', credits: 3, score: 78.0, grade: TertiaryGrade.bPlus),
      CompletedCourse(code: 'MATH 355', title: 'Discrete Mathematics II', credits: 3, score: 84.0, grade: TertiaryGrade.a),
      CompletedCourse(code: 'UGRC 220', title: 'Introduction to African Studies', credits: 3, score: 79.5, grade: TertiaryGrade.bPlus),
    ],
  ),
  const SemesterTranscript(
    semesterLabel: 'Level 200 - Second Semester',
    academicYear: '2024/2025',
    semesterGpa: 3.82,
    creditsTaken: 18,
    creditsPassed: 18,
    courses: [
      CompletedCourse(code: 'CSCD 202', title: 'Data Structures & Algorithms', credits: 3, score: 89.0, grade: TertiaryGrade.a),
      CompletedCourse(code: 'CSCD 204', title: 'Computer Organization & Architecture', credits: 3, score: 82.5, grade: TertiaryGrade.a),
      CompletedCourse(code: 'CSCD 206', title: 'Object-Oriented Java Development', credits: 3, score: 91.0, grade: TertiaryGrade.a),
      CompletedCourse(code: 'MATH 226', title: 'Introductory Abstract Algebra', credits: 3, score: 76.5, grade: TertiaryGrade.bPlus),
      CompletedCourse(code: 'MATH 224', title: 'Introductory Real Analysis I', credits: 3, score: 83.0, grade: TertiaryGrade.a),
      CompletedCourse(code: 'UGRC 110', title: 'Academic Writing II', credits: 3, score: 77.0, grade: TertiaryGrade.bPlus),
    ],
  ),
  const SemesterTranscript(
    semesterLabel: 'Level 200 - First Semester',
    academicYear: '2024/2025',
    semesterGpa: 3.88,
    creditsTaken: 18,
    creditsPassed: 18,
    courses: [
      CompletedCourse(code: 'CSCD 201', title: 'Information Systems Design', credits: 3, score: 87.0, grade: TertiaryGrade.a),
      CompletedCourse(code: 'CSCD 205', title: 'Programming with C++', credits: 3, score: 92.0, grade: TertiaryGrade.a),
      CompletedCourse(code: 'MATH 221', title: 'Linear Algebra with Applications', credits: 3, score: 85.0, grade: TertiaryGrade.a),
      CompletedCourse(code: 'MATH 223', title: 'Calculus of Several Variables', credits: 3, score: 81.5, grade: TertiaryGrade.a),
      CompletedCourse(code: 'STAT 221', title: 'Introductory Probability & Statistics', credits: 3, score: 78.5, grade: TertiaryGrade.bPlus),
      CompletedCourse(code: 'UGRC 150', title: 'Critical Thinking & Practical Logic', credits: 3, score: 84.0, grade: TertiaryGrade.a),
    ],
  ),
  const SemesterTranscript(
    semesterLabel: 'Level 100 - Second Semester',
    academicYear: '2023/2024',
    semesterGpa: 3.78,
    creditsTaken: 15,
    creditsPassed: 15,
    courses: [
      CompletedCourse(code: 'CSCD 102', title: 'Programming Fundamentals II', credits: 3, score: 88.0, grade: TertiaryGrade.a),
      CompletedCourse(code: 'MATH 122', title: 'Calculus I for Physical Sciences', credits: 3, score: 83.5, grade: TertiaryGrade.a),
      CompletedCourse(code: 'MATH 126', title: 'Algebra & Geometry', credits: 3, score: 76.0, grade: TertiaryGrade.bPlus),
      CompletedCourse(code: 'STAT 112', title: 'Introduction to Statistics', credits: 3, score: 74.0, grade: TertiaryGrade.b),
      CompletedCourse(code: 'UGRC 140', title: 'Science & Society in Africa', credits: 3, score: 82.0, grade: TertiaryGrade.a),
    ],
  ),
  const SemesterTranscript(
    semesterLabel: 'Level 100 - First Semester',
    academicYear: '2023/2024',
    semesterGpa: 3.90,
    creditsTaken: 15,
    creditsPassed: 15,
    courses: [
      CompletedCourse(code: 'CSCD 101', title: 'Introduction to Computer Science', credits: 3, score: 94.0, grade: TertiaryGrade.a),
      CompletedCourse(code: 'MATH 121', title: 'Algebra & Trigonometry', credits: 3, score: 89.5, grade: TertiaryGrade.a),
      CompletedCourse(code: 'MATH 123', title: 'Vectors & Geometry', credits: 3, score: 85.0, grade: TertiaryGrade.a),
      CompletedCourse(code: 'STAT 111', title: 'Introduction to Probability', credits: 3, score: 80.0, grade: TertiaryGrade.a),
      CompletedCourse(code: 'UGRC 110', title: 'Academic Writing I', credits: 3, score: 78.5, grade: TertiaryGrade.bPlus),
    ],
  ),
];

class TertiaryAcademicState {
  final List<TertiaryCourse> allCourses;
  final List<SemesterTranscript> transcripts;
  final int selectedLevelFilter; // 100, 200, 300, 400
  final bool isSubmittingRegistration;

  const TertiaryAcademicState({
    required this.allCourses,
    required this.transcripts,
    this.selectedLevelFilter = 300,
    this.isSubmittingRegistration = false,
  });

  List<TertiaryCourse> get registeredCourses =>
      allCourses.where((c) => c.isRegistered).toList();

  int get totalRegisteredCredits =>
      registeredCourses.fold(0, (sum, c) => sum + c.credits);

  int get maxAllowedCredits => 21;
  int get minRequiredCredits => 15;

  List<TertiaryCourse> get filteredCatalog =>
      allCourses.where((c) => c.level == selectedLevelFilter).toList();

  double get cumulativeGpa {
    if (transcripts.isEmpty) return 3.84;
    double totalPoints = 0.0;
    int totalCredits = 0;
    for (final sem in transcripts) {
      for (final c in sem.courses) {
        totalPoints += c.gradePointTotal;
        totalCredits += c.credits;
      }
    }
    return totalCredits > 0 ? (totalPoints / totalCredits) : 3.84;
  }

  TertiaryAcademicState copyWith({
    List<TertiaryCourse>? allCourses,
    List<SemesterTranscript>? transcripts,
    int? selectedLevelFilter,
    bool? isSubmittingRegistration,
  }) {
    return TertiaryAcademicState(
      allCourses: allCourses ?? this.allCourses,
      transcripts: transcripts ?? this.transcripts,
      selectedLevelFilter: selectedLevelFilter ?? this.selectedLevelFilter,
      isSubmittingRegistration: isSubmittingRegistration ?? this.isSubmittingRegistration,
    );
  }
}

class TertiaryAcademicNotifier extends StateNotifier<TertiaryAcademicState> {
  TertiaryAcademicNotifier()
      : super(
          TertiaryAcademicState(
            allCourses: _initialUniversityCourses,
            transcripts: _transcriptHistory,
          ),
        );

  void setLevelFilter(int level) {
    state = state.copyWith(selectedLevelFilter: level);
  }

  bool addCourse(String courseId) {
    final course = state.allCourses.firstWhere((c) => c.id == courseId);
    if (course.isRegistered) return true;

    final newTotal = state.totalRegisteredCredits + course.credits;
    if (newTotal > state.maxAllowedCredits) {
      return false; // Exceeds maximum 21 credits
    }

    final updated = state.allCourses.map((c) {
      if (c.id == courseId) {
        return c.copyWith(isRegistered: true);
      }
      return c;
    }).toList();

    state = state.copyWith(allCourses: updated);
    return true;
  }

  bool dropCourse(String courseId) {
    final course = state.allCourses.firstWhere((c) => c.id == courseId);
    if (!course.isRegistered) return true;

    final newTotal = state.totalRegisteredCredits - course.credits;
    if (newTotal < state.minRequiredCredits) {
      return false; // Below minimum 15 credits
    }

    final updated = state.allCourses.map((c) {
      if (c.id == courseId) {
        return c.copyWith(isRegistered: false);
      }
      return c;
    }).toList();

    state = state.copyWith(allCourses: updated);
    return true;
  }
}

final tertiaryAcademicProvider =
    StateNotifierProvider<TertiaryAcademicNotifier, TertiaryAcademicState>((ref) {
  return TertiaryAcademicNotifier();
});
