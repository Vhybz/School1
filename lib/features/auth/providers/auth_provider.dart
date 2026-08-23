import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';

// Realistic Ghanaian School & University Mock Users
class DemoUsers {
  static const EnrolledChild childPrimary = EnrolledChild(
    id: 'child-p4-001',
    name: 'Kwame Mensah Jnr.',
    className: 'Basic 4 - Emerald',
    tier: SchoolTier.primary,
    avatarUrl: 'https://images.unsplash.com/photo-1544717305-2782549b5136?w=150',
    indexNumber: 'CLIFF/PRI/2022/041',
    house: 'Osei Tutu House',
    termGpa: 3.85,
    classPosition: 3,
    totalStudents: 38,
    attendanceRate: 97.5,
    feeOutstanding: 0.0,
  );

  static const EnrolledChild childJhs = EnrolledChild(
    id: 'child-jhs-002',
    name: 'Abena Serwaa Mensah',
    className: 'JHS 2 - Gold',
    tier: SchoolTier.jhs,
    avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
    indexNumber: 'CLIFF/JHS/2021/118',
    house: 'Yaa Asantewaa House',
    termGpa: 3.92,
    classPosition: 1,
    totalStudents: 42,
    attendanceRate: 98.2,
    feeOutstanding: 450.0,
  );

  static const EnrolledChild childShs = EnrolledChild(
    id: 'child-shs-003',
    name: 'Kojo Addo Mensah',
    className: 'SHS 1 - Business B',
    tier: SchoolTier.shs,
    avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
    indexNumber: 'CLIFF/SHS/2024/302',
    house: 'Prempeh House',
    termGpa: 3.70,
    classPosition: 5,
    totalStudents: 48,
    attendanceRate: 94.0,
    feeOutstanding: 1100.0,
  );

  static const UserModel admin = UserModel(
    id: 'usr-admin-01',
    name: 'Dr. Kwame Nkrumah Boateng',
    email: 'headmaster@cliffschools.edu.gh',
    phone: '+233 24 412 3456',
    role: UserRole.admin,
    avatarUrl: 'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=200',
    designation: 'Headmaster & Director of Academics',
    schoolName: 'CLIFF ROYAL ACADEMY & SENIOR HIGH',
    campus: 'Airport Hills Main Campus',
  );

  static const UserModel teacher = UserModel(
    id: 'usr-teach-02',
    name: 'Mr. Kwabena Asante (M.Sc)',
    email: 'k.asante@cliffschools.edu.gh',
    phone: '+233 20 891 2345',
    role: UserRole.teacher,
    avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200',
    designation: 'Senior Physics Master & Form 2 Master',
    assignedClass: 'SHS 2 General Science A',
    subjects: ['Integrated Science', 'Elective Physics'],
    schoolName: 'CLIFF ROYAL ACADEMY & SENIOR HIGH',
    campus: 'Mmeredane Science Complex',
  );

  static const UserModel parent = UserModel(
    id: 'usr-par-03',
    name: 'Mrs. Akosua Mensah',
    email: 'akosua.mensah@gmail.com',
    phone: '+233 24 987 6543',
    role: UserRole.parent,
    avatarUrl: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=200',
    designation: 'Parent / PTA Executive Member',
    schoolName: 'CLIFF ROYAL ACADEMY & SENIOR HIGH',
    campus: 'Airport Hills & Mmeredane',
    children: [childPrimary, childJhs, childShs],
  );

  static const UserModel shsStudent = UserModel(
    id: 'usr-stu-04',
    name: 'Kofi Mensah (Form 2)',
    email: 'kofi.mensah@student.cliffschools.edu.gh',
    phone: '+233 55 123 7890',
    role: UserRole.shsStudent,
    avatarUrl: 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=200',
    studentTier: SchoolTier.shs,
    shsProgram: 'General Science',
    assignedClass: 'SHS 2 Science A',
    indexNumber: 'SHS/2024/0984',
    houseName: 'Prempeh House (Room 14)',
    currentSemester: 'Semester 2, 2025/2026',
    schoolName: 'CLIFF ROYAL ACADEMY & SENIOR HIGH',
    campus: 'Airport Hills Main Campus',
  );

  static const UserModel undergradStudent = UserModel(
    id: 'usr-ug-05',
    name: 'Nana Kwesi Frimpong',
    email: 'nkfrimpong@st.cliffuniversity.edu.gh',
    phone: '+233 24 556 7890',
    role: UserRole.undergradStudent,
    avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200',
    studentTier: SchoolTier.tertiary,
    academicLevel: 'Level 300',
    degreeProgramme: 'BSc Computer Science',
    facultyName: 'College of Basic & Applied Sciences',
    indexNumber: 'UG/10948192/23',
    hallOfResidence: 'Commonwealth Hall (Vandal City)',
    currentSemester: 'Second Semester 2025/2026',
    cgpa: 3.84,
    creditsRegistered: 15,
    maxCreditsAllowed: 21,
    schoolName: 'CLIFF UNIVERSITY & TERTIARY COLLEGE',
    campus: 'Legon Main Campus',
  );
}

class AuthState {
  final UserModel? currentUser;
  final bool isAuthenticated;
  final bool isLoading;
  final EnrolledChild? selectedChild; // When logged in as Parent

  const AuthState({
    this.currentUser,
    this.isAuthenticated = false,
    this.isLoading = false,
    this.selectedChild,
  });

  AuthState copyWith({
    UserModel? currentUser,
    bool? isAuthenticated,
    bool? isLoading,
    EnrolledChild? selectedChild,
  }) {
    return AuthState(
      currentUser: currentUser ?? this.currentUser,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoading: isLoading ?? this.isLoading,
      selectedChild: selectedChild ?? this.selectedChild,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier()
      : super(
          const AuthState(
            currentUser: null,
            isAuthenticated: false,
            selectedChild: null,
          ),
        );

  void loginAs(UserRole role) {
    UserModel user;
    EnrolledChild? child;

    switch (role) {
      case UserRole.admin:
        user = DemoUsers.admin;
        break;
      case UserRole.teacher:
        user = DemoUsers.teacher;
        break;
      case UserRole.parent:
        user = DemoUsers.parent;
        child = DemoUsers.childPrimary;
        break;
      case UserRole.shsStudent:
        user = DemoUsers.shsStudent;
        break;
      case UserRole.undergradStudent:
        user = DemoUsers.undergradStudent;
        break;
    }

    state = state.copyWith(
      currentUser: user,
      isAuthenticated: true,
      selectedChild: child,
    );
  }

  void switchParentActiveChild(EnrolledChild child) {
    if (state.currentUser?.role == UserRole.parent) {
      state = state.copyWith(selectedChild: child);
    }
  }

  void switchParentChild(EnrolledChild child) => switchParentActiveChild(child);

  void logout() {
    state = const AuthState(
      currentUser: null,
      isAuthenticated: false,
      selectedChild: null,
    );
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
