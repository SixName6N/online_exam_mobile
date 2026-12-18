import 'package:material_ui/material_ui.dart';

class ExamFilterChips extends StatelessWidget {
  const ExamFilterChips({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: 8,
        children: [
          _buildChip(0, labels[0]),
          _buildChip(1, labels[1]),
          _buildChip(2, labels[2]),
          _buildChip(3, labels[3]),
        ],
      ),
    );
  }

  Widget _buildChip(int index, String label) {
    final isSelected = selectedIndex == index;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      showCheckmark: false,
      selectedColor: const Color(0xFF015B7E),
      backgroundColor: Colors.white,
      side: BorderSide(
        color: isSelected
            ? const Color(0xFF015B7E)
            : const Color(0xFFC0C7CE),
      ),
      
      shape: StadiumBorder(
      ),
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : const Color(0xFF40484E),
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
      onSelected: (_) => onSelected(index),
    );
  }
}
