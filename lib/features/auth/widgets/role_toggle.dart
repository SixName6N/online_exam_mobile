import 'package:material_ui/material_ui.dart';

class RoleToggle extends StatelessWidget {
  const RoleToggle({
    super.key,
    required this.isTeacher,
    required this.onChanged,
  });

  final bool isTeacher;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 220);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFC3C9CF)),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Stack(
        children: [
          // พื้นสีอยู่ด้านหลังและเลื่อนไปยังบทบาทที่เลือก
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedAlign(
                duration: duration,
                curve: Curves.linear,
                alignment: isTeacher
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: 0.5,
                  heightFactor: 1,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: const Color(0xFF005B7E),
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: _roleButton(
                  'นักเรียน (Student)',
                  Icons.person_outline,
                  false,
                ),
              ),
              Expanded(
                child: _roleButton(
                  'ครูผู้สอน (Teacher)',
                  Icons.co_present_outlined,
                  true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _roleButton(String label, IconData icon, bool teacherRole) {
    final isSelected = teacherRole == isTeacher;

    return Semantics(
      selected: isSelected,
      child: TextButton(
        onPressed: () => onChanged(teacherRole),
        style: TextButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: isSelected ? Colors.white : const Color(0xFF26343D),
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          shape: const StadiumBorder(),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 17),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
