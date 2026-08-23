import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/attendance_model.dart';

final List<StudentAttendanceItem> _initialClassStudents = [
  const StudentAttendanceItem(
    studentId: 'stu-01',
    studentName: 'Kofi Mensah',
    indexNumber: 'SHS/2024/0984',
    avatarUrl: 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=150',
    status: AttendanceStatus.present,
    timeLogged: '07:42 AM',
  ),
  const StudentAttendanceItem(
    studentId: 'stu-02',
    studentName: 'Emmanuel Osei Bonsu',
    indexNumber: 'SHS/2024/0985',
    avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
    status: AttendanceStatus.present,
    timeLogged: '07:38 AM',
  ),
  const StudentAttendanceItem(
    studentId: 'stu-03',
    studentName: 'Jessica Darko',
    indexNumber: 'SHS/2024/0986',
    avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
    status: AttendanceStatus.present,
    timeLogged: '07:45 AM',
  ),
  const StudentAttendanceItem(
    studentId: 'stu-04',
    studentName: 'Samuel Ampofo',
    indexNumber: 'SHS/2024/0987',
    avatarUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150',
    status: AttendanceStatus.late,
    timeLogged: '08:15 AM',
    remark: 'Traffic at East Legon Underpass',
  ),
  const StudentAttendanceItem(
    studentId: 'stu-05',
    studentName: 'Beatrice Koomson',
    indexNumber: 'SHS/2024/0988',
    avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150',
    status: AttendanceStatus.absent,
    remark: 'Reported sick to Housemistress',
  ),
  const StudentAttendanceItem(
    studentId: 'stu-06',
    studentName: 'David Appiah',
    indexNumber: 'SHS/2024/0989',
    avatarUrl: 'https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?w=150',
    status: AttendanceStatus.present,
    timeLogged: '07:35 AM',
  ),
  const StudentAttendanceItem(
    studentId: 'stu-07',
    studentName: 'Kelvin Mensah',
    indexNumber: 'SHS/2024/0990',
    avatarUrl: 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=150',
    status: AttendanceStatus.present,
    timeLogged: '07:50 AM',
  ),
  const StudentAttendanceItem(
    studentId: 'stu-08',
    studentName: 'Sarah Baidoo',
    indexNumber: 'SHS/2024/0991',
    avatarUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=150',
    status: AttendanceStatus.present,
    timeLogged: '07:40 AM',
  ),
];

final List<DailyAttendanceRecord> mockStudentLogs = [
  const DailyAttendanceRecord(
    date: 'Fri, Feb 20, 2026',
    dayOfWeek: 'Friday',
    status: AttendanceStatus.present,
    checkInTime: '07:42 AM',
    gateLocation: 'Airport Hills Main Gate',
  ),
  const DailyAttendanceRecord(
    date: 'Thu, Feb 19, 2026',
    dayOfWeek: 'Thursday',
    status: AttendanceStatus.present,
    checkInTime: '07:38 AM',
    gateLocation: 'Airport Hills Main Gate',
  ),
  const DailyAttendanceRecord(
    date: 'Wed, Feb 18, 2026',
    dayOfWeek: 'Wednesday',
    status: AttendanceStatus.present,
    checkInTime: '07:45 AM',
    gateLocation: 'Airport Hills Main Gate',
  ),
  const DailyAttendanceRecord(
    date: 'Tue, Feb 17, 2026',
    dayOfWeek: 'Tuesday',
    status: AttendanceStatus.late,
    checkInTime: '08:12 AM',
    gateLocation: 'Airport Hills Main Gate',
  ),
  const DailyAttendanceRecord(
    date: 'Mon, Feb 16, 2026',
    dayOfWeek: 'Monday',
    status: AttendanceStatus.present,
    checkInTime: '07:30 AM',
    gateLocation: 'Airport Hills Main Gate',
  ),
];

class AttendanceNotifier extends StateNotifier<List<StudentAttendanceItem>> {
  AttendanceNotifier() : super(_initialClassStudents);

  void markAllPresent() {
    state = state.map((item) => item.copyWith(status: AttendanceStatus.present, timeLogged: '07:45 AM')).toList();
  }

  void updateStudentStatus(String studentId, AttendanceStatus newStatus) {
    state = state.map((item) {
      if (item.studentId == studentId) {
        return item.copyWith(status: newStatus);
      }
      return item;
    }).toList();
  }
}

final attendanceProvider = StateNotifierProvider<AttendanceNotifier, List<StudentAttendanceItem>>((ref) {
  return AttendanceNotifier();
});
