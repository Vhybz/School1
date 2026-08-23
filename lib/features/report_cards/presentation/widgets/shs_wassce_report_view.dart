import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/wassce_grading.dart';
import '../../models/report_card_model.dart';

class ShsWassceReportView extends StatelessWidget {
  final ReportCard report;

  const ShsWassceReportView({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final coreSubjects = report.subjects.where((s) => s.isCore).toList();
    final electiveSubjects = report.subjects.where((s) => !s.isCore).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Official Header Container
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.school_rounded, color: AppColors.primary, size: 26),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CLIFF SENIOR HIGH SCHOOL',
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                            letterSpacing: 0.5,
                          ),
                        ),
                        Text(
                          'Official Terminal WASSCE Academic Report',
                          style: GoogleFonts.inter(fontSize: 11.5, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Divider(),
                const SizedBox(height: 12),

                // Student Meta Grid
                Row(
                  children: [
                    Expanded(
                      child: _ReportMetaItem(label: 'Candidate Name', value: report.studentName),
                    ),
                    Expanded(
                      child: _ReportMetaItem(label: 'Index Number', value: report.indexNumber),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _ReportMetaItem(label: 'Class / Program', value: report.className),
                    ),
                    Expanded(
                      child: _ReportMetaItem(label: 'House / Room', value: report.houseName),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _ReportMetaItem(label: 'Academic Year', value: report.academicYear),
                    ),
                    Expanded(
                      child: _ReportMetaItem(label: 'Term / Semester', value: report.term),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // WASSCE Aggregate & GPA Highlight Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text('Best 6 Aggregate', style: GoogleFonts.inter(color: Colors.white70, fontSize: 11)),
                    const SizedBox(height: 4),
                    Text(
                      (report.wassceAggregate?.toString() ?? "8").padLeft(2, "0"),
                      style: GoogleFonts.outfit(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: AppColors.emerald,
                      ),
                    ),
                    Text(
                      WassceGradingHelper.getAggregateInterpretation(report.wassceAggregate ?? 8),
                      style: GoogleFonts.inter(fontSize: 10, color: Colors.white60, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                Container(width: 1, height: 48, color: Colors.white24),
                Column(
                  children: [
                    Text('Terminal GPA', style: GoogleFonts.inter(color: Colors.white70, fontSize: 11)),
                    const SizedBox(height: 4),
                    Text(
                      '${report.termGpa}',
                      style: GoogleFonts.outfit(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: AppColors.amber,
                      ),
                    ),
                    Text(
                      'Rank: ${report.classPosition} of ${report.totalStudentsInClass}',
                      style: GoogleFonts.inter(fontSize: 10, color: Colors.white60, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Core Subjects Section
          Text(
            'CORE SUBJECTS (WAEC COMPULSORY)',
            style: GoogleFonts.inter(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 8),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: coreSubjects.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final sub = coreSubjects[index];
                return _SubjectScoreTile(subject: sub);
              },
            ),
          ),

          const SizedBox(height: 20),

          // Elective Subjects Section
          Text(
            'ELECTIVE COURSES (GENERAL SCIENCE)',
            style: GoogleFonts.inter(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 8),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: electiveSubjects.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final sub = electiveSubjects[index];
                return _SubjectScoreTile(subject: sub);
              },
            ),
          ),

          const SizedBox(height: 20),

          // Remarks & Sign-off Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _RemarkSection(
                  title: 'Form Master\'s Remarks',
                  author: 'Mr. Kwabena Asante',
                  comment: report.classTeacherRemarks,
                ),
                if (report.housemasterRemarks != null) ...[
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 12),
                  _RemarkSection(
                    title: 'Housemaster\'s Remarks',
                    author: report.houseName,
                    comment: report.housemasterRemarks!,
                  ),
                ],
                const SizedBox(height: 12),
                const Divider(),
                const SizedBox(height: 12),
                _RemarkSection(
                  title: 'Headmaster\'s Sign-off & Stamp',
                  author: 'Dr. Kwame Nkrumah Boateng (Director)',
                  comment: report.headmasterRemarks,
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.emeraldLight,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.emerald.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.verified_rounded, color: AppColors.emerald, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Next Term Re-opens: ${report.nextTermBegins}',
                          style: GoogleFonts.inter(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF065F46),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // PDF Download Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Downloading Official WASSCE PDF Report Card...'),
                    backgroundColor: AppColors.primary,
                  ),
                );
              },
              icon: const Icon(Icons.picture_as_pdf_rounded, size: 18),
              label: const Text('Download Official Digitized PDF'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _ReportMetaItem extends StatelessWidget {
  final String label;
  final String value;

  const _ReportMetaItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: 10.5, color: AppColors.textMuted)),
        Text(
          value,
          style: GoogleFonts.outfit(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _SubjectScoreTile extends StatelessWidget {
  final SubjectScore subject;

  const _SubjectScoreTile({required this.subject});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14.0),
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
                    subject.name,
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    'Code: ${subject.code} • SBA (30%): ${subject.sbaScore} | Exam (70%): ${subject.examScore}',
                    style: GoogleFonts.inter(fontSize: 11, color: AppColors.textSecondary),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: subject.wassceGrade.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: subject.wassceGrade.color.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    Text(
                      '${subject.totalScore.toStringAsFixed(1)}% ',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      subject.wassceGrade.label,
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: subject.wassceGrade.color,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Remarks: "${subject.teacherRemarks}"',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontStyle: FontStyle.italic,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _RemarkSection extends StatelessWidget {
  final String title;
  final String author;
  final String comment;

  const _RemarkSection({
    required this.title,
    required this.author,
    required this.comment,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              author,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '"$comment"',
          style: GoogleFonts.inter(
            fontSize: 12,
            fontStyle: FontStyle.italic,
            color: AppColors.textSecondary,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
