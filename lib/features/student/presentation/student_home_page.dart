import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:online_exam/features/student/models/student_exam.dart';
import 'package:online_exam/features/student/widgets/exam_filter_chips.dart';
import 'package:online_exam/features/student/widgets/exam_summary_card.dart';
import 'package:online_exam/features/student/widgets/student_exam_card.dart';

class StudentHomePage extends StatefulWidget {
  const StudentHomePage({super.key});

  @override 
  State<StudentHomePage> createState() => _StudentHomePageState();
}

class _StudentHomePageState extends State<StudentHomePage> {
  int _selectedFilter = 0;
  DateTime _now = DateTime.now();
  late final List<StudentExam> _exams;
  late final Timer _clockTimer;

  @override
  void initState() {
    super.initState();
    final today = DateTime(_now.year, _now.month, _now.day);
    final tomorrow = DateTime(today.year, today.month, today.day + 1);
    final yesterday = DateTime(today.year, today.month, today.day - 1);

    // ข้อมูลตัวอย่างสำหรับลองเปิดหน้าและสลับตัวกรอง
    _exams = [
      StudentExam(
        subjectCode: 'ว23101',
        subjectName: 'วิทยาศาสตร์',
        title: 'แบบทดสอบวัดผลกลางภาค: วิทยาศาสตร์และเทคโนโลยี',
        teacher: 'ครู อ.กมลทิพย์',
        opensAt: DateTime(today.year, today.month, today.day, 9),
        closesAt: DateTime(today.year, today.month, today.day, 16, 30),
        durationMinutes: 60,
        questionCount: 10,
        score: 30,
      ),
      StudentExam(
        subjectCode: 'ค23101',
        subjectName: 'คณิตศาสตร์',
        title: 'แบบทดสอบเรื่องสมการ',
        teacher: 'ครู อ.มานะ',
        opensAt: DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 10),
        closesAt: DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 15),
        durationMinutes: 45,
        questionCount: 15,
        score: 30,
      ),
      StudentExam(
        subjectCode: 'ท23101',
        subjectName: 'ภาษาไทย',
        title: 'แบบทดสอบการอ่านจับใจความ',
        teacher: 'ครู อ.มาลี',
        opensAt: DateTime(yesterday.year, yesterday.month, yesterday.day, 9),
        closesAt: DateTime(yesterday.year, yesterday.month, yesterday.day, 16),
        durationMinutes: 30,
        questionCount: 10,
        score: 20,
        submittedAt: DateTime(
          yesterday.year,
          yesterday.month,
          yesterday.day,
          10,
        ),
      ),
    ];

    // วาดหน้าใหม่เมื่อวันหรือสถานะเปลี่ยน เช่น ถึงเวลาเปิดสอบแล้ว
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      final currentTime = DateTime.now();
      if (!DateUtils.isSameDay(currentTime, _now) ||
          _exams.any(
            (exam) => exam.statusAt(currentTime) != exam.statusAt(_now),
          )) {
        setState(() => _now = currentTime);
      }
    });
  }

  @override
  void dispose() {
    _clockTimer.cancel();
    super.dispose();
  }

  void _startExam(StudentExam exam) {
    // เช็กเวลาอีกครั้งตอนกด เผื่อข้อสอบเพิ่งปิด
    final currentTime = DateTime.now();
    if (exam.statusAt(currentTime) != ExamStatus.open) {
      setState(() => _now = currentTime);
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('หน้าห้องสอบยังไม่พร้อมใช้งาน')),
    );
  }

  Widget _examSection(String title, List<StudentExam> exams) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        _ExamStatusHeading(title: title, count: exams.length),
        for (final exam in exams)
          StudentExamCard(
            exam: exam,
            now: _now,
            onStart: () => _startExam(exam),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final openExams = <StudentExam>[];
    final upcomingExams = <StudentExam>[];
    final completedExams = <StudentExam>[];
    final expiredExams = <StudentExam>[];

    for (final exam in _exams) {
      final status = exam.statusAt(_now);
      if (status == ExamStatus.open) {
        openExams.add(exam);
      } else if (status == ExamStatus.upcoming) {
        upcomingExams.add(exam);
      } else if (status == ExamStatus.completed) {
        completedExams.add(exam);
      } else {
        expiredExams.add(exam);
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF2F6F8),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        leading: Padding(
          padding: EdgeInsets.only(left: 26),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/logo.png', width: 40, height: 40),
            ],
          ),
        ),

        title: const Text(
          'ExamHub',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontWeight: FontWeight(800), fontSize: 22),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 26),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFF015B7E),
              child: Text(
                'กพ',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
        ],
      ),

      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 16,
                children: [
                  const ExamSummaryCard(
                    student: 'พรหมอมร ม.3/1',
                    term: '1/2569',
                  ),
                  TextField(
                    onChanged: (value) {},
                    decoration: InputDecoration(
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF40484E),
                      ),
                      hintText: 'ค้นหาชื่อวิชา, รหัสวิชา...',
                      hintStyle: const TextStyle(
                        color: Color(0xFF40484E),
                        fontSize: 14,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 16,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(
                          color: Color(0xFFC0C7CE),
                        ), // ขอบสีเทาอ่อนตามรูป
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                  ExamFilterChips(
                    labels: [
                      'ทั้งหมด (${_exams.length})',
                      'เปิดสอบอยู่ (${openExams.length})',
                      'เร็วๆ นี้ (${upcomingExams.length})',
                      'สอบแล้ว (${completedExams.length})',
                    ],
                    selectedIndex: _selectedFilter,
                    onSelected: (index) =>
                        setState(() => _selectedFilter = index),
                  ),

                  // 0 คือแท็บทั้งหมด จึงผ่านเงื่อนไขครบทั้งสามข้อ
                  if (_selectedFilter == 0 || _selectedFilter == 1)
                    _examSection('กำลังเปิดให้สอบ', openExams),
                  if (_selectedFilter == 0 || _selectedFilter == 2)
                    _examSection('กำหนดการสอบเร็ว ๆ นี้', upcomingExams),
                  if (_selectedFilter == 0 && expiredExams.isNotEmpty)
                    _examSection('หมดเวลาสอบ', expiredExams),
                  if (_selectedFilter == 0 || _selectedFilter == 3)
                    _examSection('สอบแล้ว', completedExams),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ExamStatusHeading extends StatelessWidget {
  const _ExamStatusHeading({required this.title, required this.count});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    const teal = Color(0xFF00667D);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 10, color: teal),
          const SizedBox(width: 8),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF202424),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '$count รายการ',
            style: const TextStyle(
              color: teal,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
