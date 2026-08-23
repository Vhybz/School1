import 'package:flutter/material.dart';

enum AttendanceStatus {
  present(label: 'Present', color: Color(0xFF10B981), icon: Icons.check_circle_rounded),
  absent(label: 'Absent', color: Color(0xFFEF4444), icon: Icons.cancel_rounded),
  late(label: 'Late', color: Color(0xFFF59E0B), icon: Icons.access_time_filled_rounded),
  excused(label: 'Excused', color: Color(0xFF6366F1), icon: Icons.verified_user_rounded);

  final String label;
  final Color color;
  final IconData icon;
  const AttendanceStatus({required this.label, required this.color, required this.icon});
}

class StudentAttendanceItem {
  final String studentId;
  final String studentName;
  final String indexNumber;
  final String avatarUrl;
  final AttendanceStatus status;
  final String? timeLogged;
  final String? remark;

  const StudentAttendanceItem({
    required this.studentId,
    required this.studentName,
    required this.indexNumber,
    required this.avatarUrl,
    required this.status,
    this.timeLogged,
    this.remark,
  });

  StudentAttendanceItem copyWith({
    String? studentId,
    String? studentName,
    String? indexNumber,
    String? avatarUrl,
    AttendanceStatus? status,
    String? timeLogged,
    String? remark,
  }) {
    return StudentAttendanceItem(
      studentId: studentId ?? this.studentId,
      studentName: studentName ?? this.studentName,
      indexNumber: indexNumber ?? this.indexNumber,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      status: status ?? this.status,
      timeLogged: timeLogged ?? this.timeLogged,
      remark: remark ?? this.remark,
    );
  }
}

class DailyAttendanceRecord {
  final String date;
  final String dayOfWeek;
  final AttendanceStatus status;
  final String checkInTime;
  final String gateLocation;

  const DailyAttendanceRecord({
    required this.date,
    required this.dayOfWeek,
    required this.status,
    required this.checkInTime,
    required this.gateLocation,
  });
}
