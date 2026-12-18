import 'package:material_ui/material_ui.dart';

class ExamSummaryCard extends StatelessWidget {
  const ExamSummaryCard({super.key, required this.student, required this.term});

  final String student;
  final String term;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 128),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF005B79),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          const Positioned(
            right: -12,
            bottom: -34,
            child: Icon(Icons.school, size: 148, color: Color(0x38BAF6E5)),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'สวัสดี $student',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFF93DDD5)),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Text(
                    'ภาคเรียนที่ $term',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
