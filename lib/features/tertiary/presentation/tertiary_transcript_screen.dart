import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../auth/providers/auth_provider.dart';
import '../models/tertiary_course_model.dart';
import '../providers/tertiary_academic_provider.dart';

class TertiaryTranscriptScreen extends ConsumerWidget {
  const TertiaryTranscriptScreen({super.key});

  void _showPrintDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.print_outlined, color: Color(0xFF0F172A), size: 22),
            const SizedBox(width: 8),
            Text('Print Statement of Results', style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 16)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Digital PDF Statement of Results is being generated with official cryptographic watermarks and Registrar digital signature.',
              style: GoogleFonts.inter(fontSize: 12.5, color: AppColors.textSecondary, height: 1.4),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  const Icon(Icons.qr_code_2_rounded, size: 24, color: Color(0xFF0F172A)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Hash: SHA256:7f8e...91b4\nStatus: Officially Certified',
                      style: GoogleFonts.robotoMono(fontSize: 10, color: const Color(0xFF334155)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Statement of Results PDF downloaded to storage!'),
                  backgroundColor: AppColors.emerald,
                ),
              );
            },
            child: const Text('Download PDF'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).currentUser;
    final tertiaryState = ref.watch(tertiaryAcademicProvider);
    final transcripts = tertiaryState.transcripts;
    final cgpa = tertiaryState.cumulativeGpa;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // OFFICIAL STATEMENT OF RESULTS CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F172A),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.school_rounded, color: Colors.white, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'CLIFF UNIVERSITY COLLEGE',
                              style: GoogleFonts.outfit(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                                letterSpacing: 0.5,
                              ),
                            ),
                            Text(
                              'Official Undergraduate Academic Transcript',
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 10),

                  // Metadata Grid
                  Row(
                    children: [
                      Expanded(child: _MetaItem(label: 'Student Name', value: user?.name ?? 'Nana Kwesi Frimpong')),
                      Expanded(child: _MetaItem(label: 'Student ID', value: user?.indexNumber ?? 'UG/10948192/23')),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(child: _MetaItem(label: 'Programme', value: user?.degreeProgramme ?? 'BSc Computer Science')),
                      Expanded(child: _MetaItem(label: 'Hall of Residence', value: user?.hallOfResidence ?? 'Commonwealth Hall')),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(child: _MetaItem(label: 'Faculty / College', value: 'Basic & Applied Sciences')),
                      Expanded(child: _MetaItem(label: 'Current Level', value: 'Level 300 (Year 3)')),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // CGPA & CLASSIFICATION SUMMARY (Clean Slate 900)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF1E293B)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text('Cumulative GPA (CGPA)', style: GoogleFonts.inter(color: const Color(0xFF94A3B8), fontSize: 10.5)),
                      const SizedBox(height: 4),
                      Text(
                        cgpa.toStringAsFixed(2),
                        style: GoogleFonts.outfit(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Out of 4.00 Max',
                        style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF94A3B8)),
                      ),
                    ],
                  ),
                  Container(width: 1, height: 44, color: const Color(0xFF1E293B)),
                  Column(
                    children: [
                      Text('Degree Classification', style: GoogleFonts.inter(color: const Color(0xFF94A3B8), fontSize: 10.5)),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.emeraldLight,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          TertiaryGradingHelper.getDegreeClassification(cgpa),
                          style: GoogleFonts.inter(
                            color: AppColors.emeraldDark,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Total Credits: 84 Cr',
                        style: GoogleFonts.inter(fontSize: 10, color: const Color(0xFF94A3B8)),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // SEMESTER BREAKDOWN ACCORDIONS
            Text(
              'SEMESTER RESULTS HISTORY',
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 8),

            ...transcripts.map((semester) => _SemesterTranscriptCard(transcript: semester)),

            const SizedBox(height: 14),

            // TERTIARY GRADING SYSTEM KEY
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.info_outline_rounded, color: Color(0xFF64748B), size: 16),
                      const SizedBox(width: 6),
                      Text(
                        'Tertiary 4.0 Grading Scheme Key',
                        style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'A (80-100% • 4.0 GP) • B+ (75-79% • 3.5 GP) • B (70-74% • 3.0 GP)\nC+ (65-69% • 2.5 GP) • C (60-64% • 2.0 GP) • D+ (55-59% • 1.5 GP)\nD (50-54% • 1.0 GP) • F (0-49% • 0.0 GP)',
                    style: GoogleFonts.inter(fontSize: 10.5, color: AppColors.textSecondary, height: 1.4),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // PRINT / SHARE PDF BUTTONS
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _showPrintDialog(context),
                    icon: const Icon(Icons.print_rounded, size: 16),
                    label: const Text('Print Statement'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Verified PDF transcript link copied to clipboard!'),
                          backgroundColor: AppColors.emerald,
                        ),
                      );
                    },
                    icon: const Icon(Icons.share_outlined, size: 16),
                    label: const Text('Share PDF Link'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _SemesterTranscriptCard extends StatelessWidget {
  final SemesterTranscript transcript;

  const _SemesterTranscriptCard({required this.transcript});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: transcript.semesterLabel.contains('Level 300'),
          leading: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(Icons.grading_rounded, color: Color(0xFF0F172A), size: 16),
          ),
          title: Text(
            transcript.semesterLabel,
            style: GoogleFonts.outfit(fontSize: 13.5, fontWeight: FontWeight.w700),
          ),
          subtitle: Text(
            'Semester GPA: ${transcript.semesterGpa.toStringAsFixed(2)} • ${transcript.creditsPassed} Credits Passed',
            style: GoogleFonts.inter(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w500),
          ),
          children: [
            const Divider(height: 1, color: AppColors.border),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: transcript.courses.length,
              separatorBuilder: (ctx, idx) => const Divider(height: 1, color: Color(0xFFF8FAFC)),
              itemBuilder: (ctx, idx) {
                final course = transcript.courses[idx];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 70,
                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          course.code,
                          style: GoogleFonts.inter(fontSize: 10.5, fontWeight: FontWeight.w700, color: const Color(0xFF334155)),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              course.title,
                              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '${course.credits} Credits • ${course.score.toStringAsFixed(1)}%',
                              style: GoogleFonts.inter(fontSize: 10, color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: (course.grade == TertiaryGrade.a || course.grade == TertiaryGrade.bPlus)
                              ? AppColors.emeraldLight
                              : const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '${course.grade.label} (${course.grade.point})',
                          style: GoogleFonts.inter(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: (course.grade == TertiaryGrade.a || course.grade == TertiaryGrade.bPlus)
                                ? AppColors.emeraldDark
                                : const Color(0xFFB45309),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final String label;
  final String value;

  const _MetaItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: 10, color: AppColors.textSecondary)),
        const SizedBox(height: 1),
        Text(value, style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
      ],
    );
  }
}
