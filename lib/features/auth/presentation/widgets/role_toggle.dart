import 'package:flutter/material.dart';

class RoleToggle extends StatelessWidget {
  final bool isTeacher;
  final ValueChanged<bool> onChanged;

  const RoleToggle({
    super.key,
    required this.isTeacher,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<bool>(
      showSelectedIcon: false,
      style: SegmentedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 55),
        selectedBackgroundColor: const Color(0xFF005B7E),
        selectedForegroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: Colors.red
          )
        
          
          ),
      ),
      segments: const [
        ButtonSegment(
          value: false,
          icon: Icon(Icons.person_outline),
          label: Text('นักเรียน (Student) ',style: TextStyle(fontWeight: FontWeight(500)),),
        ),
        ButtonSegment(
          value: true,
          icon: Icon(Icons.co_present_outlined),
          label: Text('ครูผู้สอน (Teacher)',style: TextStyle(fontWeight: FontWeight(500)),),
        ),
      ],
      selected: {isTeacher},
      onSelectionChanged: (v) => onChanged(v.first),
    );
  }
}
