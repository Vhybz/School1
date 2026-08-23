import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../models/timetable_model.dart';

class HomeworkScreen extends StatefulWidget {
  const HomeworkScreen({super.key});

  @override
  State<HomeworkScreen> createState() => _HomeworkScreenState();
}

class _HomeworkScreenState extends State<HomeworkScreen> {
  final List<HomeworkItem> _homeworkItems = [
    const HomeworkItem(
      id: 'hw-01',
      subject: 'Elective Physics',
      title: 'Problem Set 4: Total Internal Reflection & Fiber Optics',
      teacher: 'Mr. Kwabena Asante',
      dueDate: 'Monday, Feb 23, 2026',
      dueCountdown: 'Due in 2 days',
      instructions:
          'Solve Section B questions 1 to 8 on page 142 of Nelkon & Parker. Show complete mathematical derivations and Ray diagrams.',
      isSubmitted: false,
    ),
    const HomeworkItem(
      id: 'hw-02',
      subject: 'Core Mathematics',
      title: 'Trigonometric Identities & Circle Theorems Worksheet',
      teacher: 'Mr. Emmanuel Ofori',
      dueDate: 'Wednesday, Feb 25, 2026',
      dueCountdown: 'Due in 4 days',
      instructions:
          'Complete the past WAEC questions (2018-2024) on arc length and cyclic quadrilaterals distributed during Tuesday lecture.',
      isSubmitted: false,
    ),
    const HomeworkItem(
      id: 'hw-03',
      subject: 'Chemistry',
      title: 'Volumetric Analysis Lab Report (Redox Titration)',
      teacher: 'Madam Grace Mensah',
      dueDate: 'Yesterday',
      dueCountdown: 'Submitted on time',
      instructions: 'Submit typed lab report including standard error calculation for KMnO4 titration.',
      isSubmitted: true,
      gradeReceived: '19 / 20 (Grade A1)',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _homeworkItems.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final hw = _homeworkItems[index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: hw.isSubmitted ? AppColors.emerald.withValues(alpha: 0.3) : AppColors.border,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      hw.subject,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryDark,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: hw.isSubmitted ? AppColors.emeraldLight : const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      hw.dueCountdown,
                      style: GoogleFonts.inter(
                        fontSize: 10.5,
                        fontWeight: FontWeight.bold,
                        color: hw.isSubmitted ? AppColors.emerald : const Color(0xFFB45309),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                hw.title,
                style: GoogleFonts.outfit(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Assigned by ${hw.teacher} • Due: ${hw.dueDate}',
                style: GoogleFonts.inter(fontSize: 11, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 8),
              Text(
                hw.instructions,
                style: GoogleFonts.inter(fontSize: 12.5, color: AppColors.textSecondary, height: 1.4),
              ),
              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (hw.gradeReceived != null)
                    Text(
                      'Score: ${hw.gradeReceived}',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.emerald,
                      ),
                    )
                  else
                    Text(
                      'Pending submission',
                      style: GoogleFonts.inter(fontSize: 11.5, color: AppColors.textMuted),
                    ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        // toggle
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(hw.isSubmitted ? 'Assignment marked completed!' : 'Assignment submitted!'),
                          backgroundColor: AppColors.emerald,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: hw.isSubmitted ? AppColors.emerald : AppColors.primary,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(
                      hw.isSubmitted ? 'Completed' : 'Mark Submitted',
                      style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
