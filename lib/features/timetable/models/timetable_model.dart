class TimetableSlot {
  final String time;
  final String subject;
  final String teacher;
  final String room;
  final bool isCurrent;
  final bool isCompleted;

  const TimetableSlot({
    required this.time,
    required this.subject,
    required this.teacher,
    required this.room,
    this.isCurrent = false,
    this.isCompleted = false,
  });
}

class HomeworkItem {
  final String id;
  final String subject;
  final String title;
  final String teacher;
  final String dueDate;
  final String dueCountdown;
  final String instructions;
  final bool isSubmitted;
  final String? gradeReceived;

  const HomeworkItem({
    required this.id,
    required this.subject,
    required this.title,
    required this.teacher,
    required this.dueDate,
    required this.dueCountdown,
    required this.instructions,
    required this.isSubmitted,
    this.gradeReceived,
  });
}
