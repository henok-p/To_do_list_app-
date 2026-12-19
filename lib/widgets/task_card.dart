import 'package:flutter/material.dart';
import '../models/task.dart';
import 'task_tile.dart';

class TaskCard extends StatelessWidget {
  final List<Task> tasks;
  final void Function(String id) onToggle;
  final void Function(String id, BuildContext context) onDelete;
  const TaskCard({
    super.key,
    required this.tasks,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            for (int i = 0; i < tasks.length; i++) ...[
              Dismissible(
                key: ValueKey(tasks[i].id),
                direction: DismissDirection.endToStart,
                onDismissed: (_) => onDelete(tasks[i].id, context),
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 24),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: TaskTile(
                    task: tasks[i],
                    onToggle: () => onToggle(tasks[i].id),
                  ),
                ),
              ),
              if (i < tasks.length - 1) const Divider(height: 1),
            ],
          ],
        ),
      ),
    );
  }
}
