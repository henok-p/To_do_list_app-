import 'package:flutter/material.dart';
import '../theme.dart';

enum DueOption { today, tomorrow, none }

String dueLabel(DueOption o) => switch (o) {
      DueOption.today => 'Today',
      DueOption.tomorrow => 'Tomorrow',
      DueOption.none => 'No date',
    };

class DueDateSelector extends StatelessWidget {
  final DueOption selected;
  final ValueChanged<DueOption> onChanged;
  const DueDateSelector(
      {super.key, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.chip,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          for (final option in DueOption.values)
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(option),
                behavior: HitTestBehavior.opaque,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected == option ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Text(
                    selected == option
                        ? '✓ ${dueLabel(option)}'
                        : dueLabel(option),
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
