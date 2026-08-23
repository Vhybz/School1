import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../models/timetable_model.dart';
import 'homework_screen.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedDayIndex = 4; // Friday default

  final List<String> _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'];

  final Map<int, List<TimetableSlot>> _dailySchedules = {
    0: const [
      TimetableSlot(time: '08:00 - 09:15 AM', subject: 'Core Mathematics', teacher: 'Mr. Emmanuel Ofori', room: 'Room 201', isCompleted: true),
      TimetableSlot(time: '09:30 - 10:45 AM', subject: 'Integrated Science', teacher: 'Mr. Kwabena Asante', room: 'Science Lab 1', isCompleted: true),
      TimetableSlot(time: '11:15 - 12:30 PM', subject: 'English Language', teacher: 'Mrs. Cynthia Mensah', room: 'Room 201', isCompleted: true),
      TimetableSlot(time: '01:30 - 02:45 PM', subject: 'Elective Physics', teacher: 'Mr. Kwabena Asante', room: 'Physics Lab', isCompleted: true),
    ],
    1: const [
      TimetableSlot(time: '08:00 - 09:15 AM', subject: 'Elective Mathematics', teacher: 'Dr. Joseph Darko', room: 'Maths Lab', isCompleted: true),
      TimetableSlot(time: '09:30 - 10:45 AM', subject: 'Chemistry Lab', teacher: 'Madam Grace Mensah', room: 'Chem Lab 2', isCompleted: true),
      TimetableSlot(time: '11:15 - 12:30 PM', subject: 'Social Studies', teacher: 'Mr. Daniel Appiah', room: 'Room 201', isCompleted: true),
      TimetableSlot(time: '01:30 - 02:45 PM', subject: 'Biology', teacher: 'Dr. Agnes Sarpong', room: 'Bio Lab', isCompleted: true),
    ],
    2: const [
      TimetableSlot(time: '08:00 - 09:15 AM', subject: 'Core Mathematics', teacher: 'Mr. Emmanuel Ofori', room: 'Room 201', isCompleted: true),
      TimetableSlot(time: '09:30 - 10:45 AM', subject: 'Elective Physics', teacher: 'Mr. Kwabena Asante', room: 'Physics Lab', isCompleted: true),
      TimetableSlot(time: '11:15 - 12:30 PM', subject: 'English Language', teacher: 'Mrs. Cynthia Mensah', room: 'Room 201', isCompleted: true),
      TimetableSlot(time: '01:30 - 02:45 PM', subject: 'Library & Research', teacher: 'Head Librarian', room: 'Main Library', isCompleted: true),
    ],
    3: const [
      TimetableSlot(time: '08:00 - 09:15 AM', subject: 'Chemistry', teacher: 'Madam Grace Mensah', room: 'Room 201', isCompleted: true),
      TimetableSlot(time: '09:30 - 10:45 AM', subject: 'Elective Mathematics', teacher: 'Dr. Joseph Darko', room: 'Room 201', isCompleted: true),
      TimetableSlot(time: '11:15 - 12:30 PM', subject: 'Biology Lab', teacher: 'Dr. Agnes Sarpong', room: 'Bio Lab', isCompleted: true),
      TimetableSlot(time: '01:30 - 02:45 PM', subject: 'Physical Education', teacher: 'Coach Adams', room: 'Sports Complex', isCompleted: true),
    ],
    4: const [
      TimetableSlot(time: '08:00 - 09:15 AM', subject: 'Integrated Science', teacher: 'Mr. Kwabena Asante', room: 'Science Lab 1', isCompleted: true),
      TimetableSlot(time: '09:30 - 10:50 AM', subject: 'Elective Physics: Optics Lab', teacher: 'Mr. Kwabena Asante', room: 'Physics Lab 2', isCurrent: true),
      TimetableSlot(time: '11:15 - 12:35 PM', subject: 'Social Studies Seminar', teacher: 'Mr. Daniel Appiah', room: 'Lecture Hall A'),
      TimetableSlot(time: '01:30 - 02:45 PM', subject: 'WASSCE Mock Problem Solving', teacher: 'Science Faculty', room: 'Hall B'),
    ],
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slots = _dailySchedules[_selectedDayIndex] ?? [];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: Container(
          color: Colors.white,
          child: TabBar(
            controller: _tabController,
            indicatorColor: AppColors.primary,
            indicatorWeight: 3,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondary,
            labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 13.5),
            tabs: const [
              Tab(text: 'Weekly Schedule', icon: Icon(Icons.calendar_view_week_rounded, size: 16)),
              Tab(text: 'Homework & Tasks', icon: Icon(Icons.assignment_outlined, size: 16)),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Weekly Timetable Tab
          Column(
            children: [
              // Day Selector Bar
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(_days.length, (index) {
                    final isSelected = _selectedDayIndex == index;
                    return InkWell(
                      onTap: () => setState(() => _selectedDayIndex = index),
                      borderRadius: BorderRadius.circular(12),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primary : AppColors.surfaceVariant,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _days[index],
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                            color: isSelected ? Colors.white : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              const Divider(height: 1),

              // Periods List
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: slots.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final slot = slots[index];
                    return _PeriodSlotCard(slot: slot);
                  },
                ),
              ),
            ],
          ),

          // Homework Tab
          const HomeworkScreen(),
        ],
      ),
    );
  }
}

class _PeriodSlotCard extends StatelessWidget {
  final TimetableSlot slot;

  const _PeriodSlotCard({required this.slot});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: slot.isCurrent
              ? AppColors.primary
              : slot.isCompleted
                  ? AppColors.border
                  : AppColors.border,
          width: slot.isCurrent ? 2 : 1,
        ),
        boxShadow: slot.isCurrent
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: slot.isCurrent
                  ? AppColors.primaryLight
                  : slot.isCompleted
                      ? AppColors.surfaceVariant
                      : AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Icon(
                  slot.isCompleted
                      ? Icons.check_circle_rounded
                      : slot.isCurrent
                          ? Icons.play_circle_fill_rounded
                          : Icons.schedule_rounded,
                  size: 18,
                  color: slot.isCurrent
                      ? AppColors.primary
                      : slot.isCompleted
                          ? AppColors.emerald
                          : AppColors.textSecondary,
                ),
                const SizedBox(height: 4),
                Text(
                  slot.time.split(' - ').first,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: slot.isCurrent ? AppColors.primary : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        slot.subject,
                        style: GoogleFonts.outfit(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    if (slot.isCurrent)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.emeraldLight,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'IN PROGRESS',
                          style: GoogleFonts.inter(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: AppColors.emerald,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${slot.teacher} • ${slot.room}',
                  style: GoogleFonts.inter(fontSize: 11.5, color: AppColors.textSecondary),
                ),
                Text(
                  'Period Duration: ${slot.time}',
                  style: GoogleFonts.inter(fontSize: 10.5, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
