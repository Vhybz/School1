import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../models/tertiary_course_model.dart';
import '../providers/tertiary_academic_provider.dart';

class CourseRegistrationScreen extends ConsumerWidget {
  const CourseRegistrationScreen({super.key});

  void _showSubmitConfirmation(BuildContext context, int totalCredits) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.emeraldLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.check_circle_outline_rounded, color: AppColors.emerald, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Submit Course Registration',
                        style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      Text(
                        'Semester 2, 2025/2026 Session',
                        style: GoogleFonts.inter(fontSize: 11.5, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Registered Credits:', style: GoogleFonts.inter(fontSize: 12.5, fontWeight: FontWeight.w600)),
                  Text(
                    '$totalCredits Credits',
                    style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w800, color: const Color(0xFF0F172A)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Your registered courses will be submitted to the Department of Computer Science & Academic Affairs for official semester exam indexing.',
              style: GoogleFonts.inter(fontSize: 11.5, color: AppColors.textSecondary, height: 1.4),
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Course Registration successfully submitted to Academic Affairs!'),
                    backgroundColor: AppColors.emerald,
                  ),
                );
              },
              child: const Text('Confirm & Submit Registration'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tertiaryState = ref.watch(tertiaryAcademicProvider);
    final notifier = ref.read(tertiaryAcademicProvider.notifier);
    final totalCredits = tertiaryState.totalRegisteredCredits;
    final maxCredits = tertiaryState.maxAllowedCredits;
    final minCredits = tertiaryState.minRequiredCredits;
    final selectedLevel = tertiaryState.selectedLevelFilter;
    final courses = tertiaryState.filteredCatalog;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CREDIT LOAD PROGRESS GAUGE (Clean Slate 900)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF1E293B)),
              ),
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
                            'SEMESTER CREDIT HOURS LOAD',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF94A3B8),
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '$totalCredits / $maxCredits Credits',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: (totalCredits >= minCredits && totalCredits <= maxCredits)
                              ? AppColors.emeraldLight
                              : AppColors.roseLight,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          (totalCredits >= minCredits && totalCredits <= maxCredits) ? 'VALID LOAD' : 'INVALID LOAD',
                          style: GoogleFonts.inter(
                            color: (totalCredits >= minCredits && totalCredits <= maxCredits)
                                ? AppColors.emeraldDark
                                : AppColors.roseDark,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: totalCredits / maxCredits,
                      minHeight: 6,
                      backgroundColor: const Color(0xFF1E293B),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        totalCredits > maxCredits
                            ? AppColors.rose
                            : totalCredits < minCredits
                                ? AppColors.amber
                                : const Color(0xFF38BDF8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Minimum: $minCredits Credits', style: GoogleFonts.inter(color: const Color(0xFF94A3B8), fontSize: 10.5)),
                      Text('Maximum: $maxCredits Credits', style: GoogleFonts.inter(color: const Color(0xFF94A3B8), fontSize: 10.5)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // LEVEL FILTER TABS (100, 200, 300, 400)
            Text(
              'COURSE CATALOG BY LEVEL',
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  _LevelTabButton(
                    label: 'Level 100',
                    isSelected: selectedLevel == 100,
                    onTap: () => notifier.setLevelFilter(100),
                  ),
                  _LevelTabButton(
                    label: 'Level 200',
                    isSelected: selectedLevel == 200,
                    onTap: () => notifier.setLevelFilter(200),
                  ),
                  _LevelTabButton(
                    label: 'Level 300',
                    isSelected: selectedLevel == 300,
                    onTap: () => notifier.setLevelFilter(300),
                  ),
                  _LevelTabButton(
                    label: 'Level 400',
                    isSelected: selectedLevel == 400,
                    onTap: () => notifier.setLevelFilter(400),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // LIST OF COURSES
            ...courses.map((course) {
              return _CatalogCourseItem(
                course: course,
                onAdd: () {
                  final success = notifier.addCourse(course.id);
                  if (!success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Cannot exceed the maximum limit of 21 credit hours per semester.'),
                        backgroundColor: AppColors.rose,
                      ),
                    );
                  }
                },
                onDrop: () {
                  final success = notifier.dropCourse(course.id);
                  if (!success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Cannot drop below the minimum required 15 credit hours.'),
                        backgroundColor: AppColors.amber,
                      ),
                    );
                  }
                },
              );
            }),

            const SizedBox(height: 18),

            // SUBMIT BUTTON
            ElevatedButton(
              onPressed: () => _showSubmitConfirmation(context, totalCredits),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.send_rounded, size: 16),
                  const SizedBox(width: 8),
                  Text('Submit Course Registration ($totalCredits Credits)'),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _LevelTabButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _LevelTabButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 7),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 3,
                      offset: const Offset(0, 1),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 11.5,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? const Color(0xFF0F172A) : const Color(0xFF64748B),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CatalogCourseItem extends StatelessWidget {
  final TertiaryCourse course;
  final VoidCallback onAdd;
  final VoidCallback onDrop;

  const _CatalogCourseItem({
    required this.course,
    required this.onAdd,
    required this.onDrop,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: course.isRegistered ? const Color(0xFF0F172A) : AppColors.border,
          width: course.isRegistered ? 1.2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2.5),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  course.code,
                  style: GoogleFonts.inter(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF334155),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '${course.credits} Credits',
                style: GoogleFonts.inter(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              if (course.isRegistered)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.emeraldLight,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Enrolled',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.emeraldDark,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            course.title,
            style: GoogleFonts.outfit(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            course.description,
            style: GoogleFonts.inter(fontSize: 11, color: AppColors.textSecondary, height: 1.35),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.schedule_rounded, size: 12, color: Color(0xFF94A3B8)),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  '${course.scheduleTime} • ${course.venue}',
                  style: GoogleFonts.inter(fontSize: 10.5, color: const Color(0xFF64748B)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Lecturer: ${course.lecturer}',
                style: GoogleFonts.inter(fontSize: 10.5, fontWeight: FontWeight.w500, color: AppColors.textSecondary),
              ),
              if (course.isRegistered)
                TextButton(
                  onPressed: onDrop,
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    minimumSize: const Size(50, 28),
                  ),
                  child: Text(
                    'Drop Course',
                    style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.rose),
                  ),
                )
              else
                OutlinedButton(
                  onPressed: onAdd,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    minimumSize: const Size(60, 28),
                  ),
                  child: Text(
                    'Add Course',
                    style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
