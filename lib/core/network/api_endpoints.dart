class ApiEndpoints {
  static const String baseUrl = 'http://10.0.2.2:8000/api'; // Android Emulator default / localhost

  // Auth
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String profile = '/auth/user';

  // Dashboard & Analytics
  static const String adminAnalytics = '/admin/dashboard/stats';
  static const String teacherDashboard = '/teacher/dashboard';
  static const String parentDashboard = '/parent/dashboard';
  static const String studentDashboard = '/student/dashboard';

  // Academic & Reports
  static const String reportCards = '/report-cards';
  static const String studentReportCard = '/student/report-card';
  static const String marksEntry = '/academics/marks/entry';
  static const String timetable = '/timetable/my-schedule';

  // Attendance
  static const String attendanceRollCall = '/attendance/roll-call';
  static const String attendanceSubmit = '/attendance/bulk-record';
  static const String studentAttendance = '/student/attendance';

  // Fees & Payments
  static const String invoices = '/fees/invoices';
  static const String momoInitiate = '/fees/momo/checkout';
  static const String momoVerify = '/fees/momo/verify';

  // Community Feed & Video Clips
  static const String feedPosts = '/feed/posts';
  static const String feedCreatePost = '/feed/posts';
  static const String announcements = '/announcements';
}
