import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../auth/providers/auth_provider.dart';

class StudentDashboardView extends ConsumerWidget {
  final Function(int tabIndex)? onNavigateTab;

  const StudentDashboardView({
    super.key,
    this.onNavigateTab,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.currentUser;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Student Hero Profile Card (Clean Slate 900)
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF1E293B)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundImage: NetworkImage(user?.avatarUrl ?? ''),
                      backgroundColor: const Color(0xFF334155),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.name ?? 'Kofi Mensah',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '${user?.shsProgram ?? "General Science"} • ${user?.assignedClass ?? "SHS 2 Science A"}',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF94A3B8),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: const Color(0xFF334155)),
                      ),
                      child: Text(
                        'SHS 2',
                        style: GoogleFonts.inter(
                          color: const Color(0xFFCBD5E1),
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Divider(color: Color(0xFF1E293B), height: 1),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _StudentInfoPill(
                      label: 'House / Room',
                      value: user?.houseName ?? 'Prempeh House',
                      icon: Icons.cottage_outlined,
                    ),
                    _StudentInfoPill(
                      label: 'Index Number',
                      value: user?.indexNumber ?? 'SHS/2024/0984',
                      icon: Icons.badge_outlined,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Next Lecture Countdown Banner
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.schedule_rounded, color: AppColors.primaryAccent, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'NEXT PERIOD IN 24 MINS',
                        style: GoogleFonts.inter(
                          color: AppColors.primaryAccent,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Elective Physics: Optics & Lens Lab',
                        style: GoogleFonts.outfit(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Physics Lab 2 • Mr. Kwabena Asante',
                        style: GoogleFonts.inter(
                          color: AppColors.textSecondary,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // WASSCE Academic Performance Snapshot
          Text(
            'WASSCE 9-POINT PERFORMANCE SNAPSHOT',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _AcademicScoreBox(
                  title: 'Best 6 Aggregate',
                  score: '08',
                  subtext: 'Distinction (Top 2%)',
                  color: AppColors.emerald,
                ),
                Container(width: 1, height: 48, color: AppColors.border),
                _AcademicScoreBox(
                  title: 'Core Aggregate',
                  score: '04',
                  subtext: 'Math, Eng, Sci (A1, A1, B2)',
                  color: const Color(0xFF0F172A),
                ),
                Container(width: 1, height: 48, color: AppColors.border),
                _AcademicScoreBox(
                  title: 'Electives Agg.',
                  score: '04',
                  subtext: 'Phys, Chem, Bio (A1, A1, B2)',
                  color: const Color(0xFF0F172A),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Today's Timetable Schedule
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "TODAY'S TIMETABLE SCHEDULE",
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                  letterSpacing: 0.8,
                ),
              ),
              InkWell(
                onTap: () => onNavigateTab?.call(1),
                child: Text(
                  'Full Weekly Grid >',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryAccent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          const _PeriodScheduleItem(
            time: '08:00 - 09:20',
            subject: 'Core Mathematics',
            teacher: 'Mr. Emmanuel Osei',
            room: 'Room 204 (Science Block)',
            isCurrent: false,
            status: 'Completed',
          ),
          const _PeriodScheduleItem(
            time: '09:30 - 10:50',
            subject: 'Elective Physics (Lab)',
            teacher: 'Mr. Kwabena Asante',
            room: 'Physics Lab 2',
            isCurrent: true,
            status: 'Next Class',
          ),
          const _PeriodScheduleItem(
            time: '11:10 - 12:30',
            subject: 'Elective Chemistry',
            teacher: 'Dr. Rebecca Mensah',
            room: 'Chemistry Lab 1',
            isCurrent: false,
            status: 'Upcoming',
          ),

          const SizedBox(height: 18),

          // Student Actions Grid
          Text(
            'STUDENT SERVICES',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),

          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 2.3,
            children: [
              _StudentActionCard(
                title: 'Report Card',
                subtitle: 'WASSCE 9-Point View',
                icon: Icons.grading_rounded,
                onTap: () => onNavigateTab?.call(2),
              ),
              _StudentActionCard(
                title: 'Timetable',
                subtitle: 'Periods & Labs',
                icon: Icons.calendar_month_rounded,
                onTap: () => onNavigateTab?.call(1),
              ),
              _StudentActionCard(
                title: 'Homework Tasks',
                subtitle: '3 Pending Due',
                icon: Icons.assignment_outlined,
                onTap: () {},
              ),
              _StudentActionCard(
                title: 'Campus Feed',
                subtitle: 'News & Events',
                icon: Icons.feed_rounded,
                onTap: () => onNavigateTab?.call(3),
              ),
            ],
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _StudentInfoPill extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StudentInfoPill({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF94A3B8), size: 15),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.inter(color: const Color(0xFF94A3B8), fontSize: 10),
            ),
            Text(
              value,
              style: GoogleFonts.inter(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ],
    );
  }
}

class _AcademicScoreBox extends StatelessWidget {
  final String title;
  final String score;
  final String subtext;
  final Color color;

  const _AcademicScoreBox({
    required this.title,
    required this.score,
    required this.subtext,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: GoogleFonts.inter(fontSize: 10.5, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 4),
        Text(
          score,
          style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.w800, color: color),
        ),
        const SizedBox(height: 2),
        Text(
          subtext,
          style: GoogleFonts.inter(fontSize: 9.5, color: AppColors.textMuted),
        ),
      ],
    );
  }
}

class _PeriodScheduleItem extends StatelessWidget {
  final String time;
  final String subject;
  final String teacher;
  final String room;
  final bool isCurrent;
  final String status;

  const _PeriodScheduleItem({
    required this.time,
    required this.subject,
    required this.teacher,
    required this.room,
    required this.isCurrent,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isCurrent ? const Color(0xFFF8FAFC) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCurrent ? AppColors.primaryAccent.withValues(alpha: 0.5) : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: isCurrent ? AppColors.primaryAccentLight : const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              time,
              style: GoogleFonts.inter(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: isCurrent ? AppColors.primaryAccent : const Color(0xFF475569),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subject,
                  style: GoogleFonts.outfit(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  '$teacher • $room',
                  style: GoogleFonts.inter(fontSize: 11, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: isCurrent ? AppColors.emeraldLight : const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              status,
              style: GoogleFonts.inter(
                fontSize: 9.5,
                fontWeight: FontWeight.w700,
                color: isCurrent ? AppColors.emeraldDark : const Color(0xFF64748B),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StudentActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _StudentActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF0F172A), size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(fontSize: 10, color: AppColors.textSecondary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
