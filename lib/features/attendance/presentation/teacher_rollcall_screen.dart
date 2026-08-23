import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../models/attendance_model.dart';
import '../providers/attendance_provider.dart';

class TeacherRollcallScreen extends ConsumerStatefulWidget {
  const TeacherRollcallScreen({super.key});

  @override
  ConsumerState<TeacherRollcallScreen> createState() => _TeacherRollcallScreenState();
}

class _TeacherRollcallScreenState extends ConsumerState<TeacherRollcallScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final students = ref.watch(attendanceProvider);

    final filteredStudents = students.where((s) {
      return s.studentName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          s.indexNumber.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    final presentCount = students.where((s) => s.status == AttendanceStatus.present).length;
    final absentCount = students.where((s) => s.status == AttendanceStatus.absent).length;
    final lateCount = students.where((s) => s.status == AttendanceStatus.late).length;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Class Header & Summary Counters
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'SHS 2 General Science A',
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          'Daily Morning Roll Call • Friday, Feb 20',
                          style: GoogleFonts.inter(fontSize: 11.5, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        ref.read(attendanceProvider.notifier).markAllPresent();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('All 42 registered students marked Present!'),
                            backgroundColor: AppColors.emerald,
                          ),
                        );
                      },
                      icon: const Icon(Icons.done_all_rounded, size: 16),
                      label: const Text('Mark All Present'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.emerald,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Summary Counters Row
                Row(
                  children: [
                    _RollSummaryPill(label: 'Present', count: '$presentCount', color: AppColors.emerald),
                    const SizedBox(width: 8),
                    _RollSummaryPill(label: 'Absent', count: '$absentCount', color: AppColors.rose),
                    const SizedBox(width: 8),
                    _RollSummaryPill(label: 'Late', count: '$lateCount', color: AppColors.amber),
                  ],
                ),
                const SizedBox(height: 12),

                // Search Bar
                TextField(
                  onChanged: (val) => setState(() => _searchQuery = val),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search_rounded, size: 18, color: AppColors.textSecondary),
                    hintText: 'Search student name or index number...',
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    filled: true,
                    fillColor: AppColors.surfaceVariant,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Students Roster List
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: filteredStudents.length,
              separatorBuilder: (context, index) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final student = filteredStudents[index];
                return _StudentAttendanceCard(
                  student: student,
                  onStatusChanged: (newStatus) {
                    ref.read(attendanceProvider.notifier).updateStudentStatus(student.studentId, newStatus);
                  },
                );
              },
            ),
          ),

          // Bottom Submit Action Bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Attendance submitted & synced to CLIFF Central Cloud!'),
                      backgroundColor: AppColors.primary,
                    ),
                  );
                },
                icon: const Icon(Icons.cloud_upload_rounded, size: 18),
                label: const Text('Save & Submit Roll-Call Record'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RollSummaryPill extends StatelessWidget {
  final String label;
  final String count;
  final Color color;

  const _RollSummaryPill({required this.label, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              count,
              style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.bold, color: color),
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: color),
            ),
          ],
        ),
      ),
    );
  }
}

class _StudentAttendanceCard extends StatelessWidget {
  final StudentAttendanceItem student;
  final Function(AttendanceStatus) onStatusChanged;

  const _StudentAttendanceCard({
    required this.student,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(student.avatarUrl),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.studentName,
                      style: GoogleFonts.outfit(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      '${student.indexNumber} ${student.timeLogged != null ? "• In at ${student.timeLogged!}" : ""}',
                      style: GoogleFonts.inter(fontSize: 11, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: student.status.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  student.status.label,
                  style: GoogleFonts.inter(
                    fontSize: 10.5,
                    fontWeight: FontWeight.bold,
                    color: student.status.color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _StatusToggleBtn(
                label: 'Present',
                status: AttendanceStatus.present,
                currentStatus: student.status,
                onTap: () => onStatusChanged(AttendanceStatus.present),
              ),
              const SizedBox(width: 6),
              _StatusToggleBtn(
                label: 'Late',
                status: AttendanceStatus.late,
                currentStatus: student.status,
                onTap: () => onStatusChanged(AttendanceStatus.late),
              ),
              const SizedBox(width: 6),
              _StatusToggleBtn(
                label: 'Absent',
                status: AttendanceStatus.absent,
                currentStatus: student.status,
                onTap: () => onStatusChanged(AttendanceStatus.absent),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusToggleBtn extends StatelessWidget {
  final String label;
  final AttendanceStatus status;
  final AttendanceStatus currentStatus;
  final VoidCallback onTap;

  const _StatusToggleBtn({
    required this.label,
    required this.status,
    required this.currentStatus,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = currentStatus == status;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: isSelected ? status.color : AppColors.surfaceVariant,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
