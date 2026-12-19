import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/app_header.dart';
import '../widgets/primary_button.dart';
import '../widgets/progress_card.dart';
import '../widgets/section_header.dart';
import '../widgets/task_card.dart';
import 'new_task_screen.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  void _handleDelete(BuildContext context, TaskProvider provider, String id) {
    provider.deleteTask(id);
    
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Task deleted'),
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: 'Undo',
          textColor: Colors.yellow,
          onPressed: () {
            provider.undoDelete();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final todo = provider.todo;
    final done = provider.completed;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            const AppHeader(),
            const SizedBox(height: 28),
            const Text('Today',
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800)),
            Text(DateFormat('EEEE, MMMM d').format(DateTime.now()),
                style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 24),
            ProgressCard(done: done.length, total: provider.total),
            const SizedBox(height: 28),
            SectionHeader(title: 'To do', count: todo.length),
            const SizedBox(height: 10),
            if (todo.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Center(
                  child: Text('Nothing to do. Tap New task to add one.',
                      style: TextStyle(fontSize: 16)),
                ),
              )
            else
              TaskCard(
                tasks: todo,
                onToggle: provider.toggle,
                onDelete: (id, ctx) => _handleDelete(context, provider, id),
              ),
            if (done.isNotEmpty) ...[
              const SizedBox(height: 28),
              SectionHeader(title: 'Completed', count: done.length),
              const SizedBox(height: 10),
              TaskCard(
                tasks: done,
                onToggle: provider.toggle,
                onDelete: (id, ctx) => _handleDelete(context, provider, id),
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: PrimaryButton(
            label: 'New task',
            icon: Icons.add,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const NewTaskScreen()),
            ),
          ),
        ),
      ),
    );
  }
}
