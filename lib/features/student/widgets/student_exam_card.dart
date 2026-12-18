import 'package:material_ui/material_ui.dart';
import 'package:online_exam/features/student/models/student_exam.dart';

class StudentExamCard extends StatelessWidget {
  const StudentExamCard({
    super.key,
    required this.exam,
    required this.now,
    required this.onStart,
  });

  final StudentExam exam;
  final DateTime now;
  final VoidCallback onStart;

  String _formatSchedule(DateTime dateTime) {
    final time = dateTime.toLocal();
    final today = now.toLocal();
    final tomorrow = DateTime(today.year, today.month, today.day + 1);

    String day = '${time.day}/${time.month}/${time.year + 543}';
    if (DateUtils.isSameDay(time, today)) {
      day = 'วันนี้';
    } else if (DateUtils.isSameDay(time, tomorrow)) {
      day = 'พรุ่งนี้';
    }

    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$day $hour:$minute น.';
  }

  @override
  Widget build(BuildContext context) {
    const teal = Color(0xFF005B79);
    const slate = Color(0xFF394550);
    const amberInk = Color(0xFF694204);
    final status = exam.statusAt(now);

    String buttonText = 'เข้าสู่ห้องสอบ (Start Exam) →';
    if (status == ExamStatus.upcoming) {
      buttonText = 'เริ่มสอบ ${_formatSchedule(exam.opensAt)}';
    } else if (status == ExamStatus.completed) {
      buttonText = 'ส่งข้อสอบแล้ว';
    } else if (status == ExamStatus.expired) {
      buttonText = 'หมดเวลาสอบ';
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFD7DDE1)),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10003545),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Wrap ให้ป้ายเวลาขึ้นบรรทัดใหม่ได้เมื่อจอแคบ
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            
            spacing: 10,
            runSpacing: 8,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFC3E7FB),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${exam.subjectCode} ${exam.subjectName}',
                  style: const TextStyle(
                    color: teal,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFDEB7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        'เปิดสอบ: ${_formatSchedule(exam.opensAt)}\n'
                        'ปิดสอบ: ${_formatSchedule(exam.closesAt)}',
                        style: const TextStyle(color: amberInk, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            exam.title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF202424),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.person_outline, size: 19, color: slate),
              const SizedBox(width: 7),
              Expanded(
                child: Text(exam.teacher, style: const TextStyle(color: slate)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F1F2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.assignment_outlined, size: 18, color: teal),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${exam.durationMinutes} นาที • ${exam.questionCount} ข้อ • ${exam.score} คะแนน',
                    style: const TextStyle(color: slate),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          FilledButton(
            onPressed: status == ExamStatus.open ? onStart : null,
            style: FilledButton.styleFrom(
              backgroundColor: teal,
              minimumSize: const Size(0, 46),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(buttonText, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}
