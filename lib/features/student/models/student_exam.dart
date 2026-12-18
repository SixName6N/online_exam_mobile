enum ExamStatus { open, upcoming, completed, expired }

class StudentExam {
  const StudentExam({
    required this.subjectCode,
    required this.subjectName,
    required this.title,
    required this.teacher,
    required this.opensAt,
    required this.closesAt,
    required this.durationMinutes,
    required this.questionCount,
    required this.score,
    this.submittedAt,
  });

  final String subjectCode;
  final String subjectName;
  final String title;
  final String teacher;
  final DateTime opensAt;
  final DateTime closesAt;
  final int durationMinutes;
  final int questionCount;
  final int score;
  final DateTime? submittedAt;

  ExamStatus statusAt(DateTime now) {
    // เช็กการส่งก่อน เพราะนักเรียนอาจส่งแล้วในช่วงที่ข้อสอบยังเปิด
    if (submittedAt != null) {
      return ExamStatus.completed;
    }
    if (now.isBefore(opensAt)) {
      return ExamStatus.upcoming;
    }
    if (now.isBefore(closesAt)) {
      return ExamStatus.open;
    }
    return ExamStatus.expired;
  }
}
