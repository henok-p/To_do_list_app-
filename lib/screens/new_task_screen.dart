import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';
import '../theme.dart';
import '../widgets/due_date_selector.dart';
import '../widgets/primary_button.dart';

class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  final _nameController = TextEditingController();
  final _notesController = TextEditingController();
  DueOption _due = DueOption.today;
  bool _showError = false;

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  InputDecoration _fieldStyle(String hint, {String? errorText}) {
    return InputDecoration(
      hintText: hint,
      errorText: errorText,
      counterText: '',
      filled: true,
      fillColor: AppColors.chip,
      contentPadding: const EdgeInsets.all(18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    );
  }

  void _save() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _showError = true);
      return;
    }

    final now = DateTime.now();
    final DateTime? due = switch (_due) {
      DueOption.today => DateTime(now.year, now.month, now.day),
      DueOption.tomorrow => DateTime(now.year, now.month, now.day + 1),
      DueOption.none => null,
    };

    context.read<TaskProvider>().addTask(
          Task(
            id: now.millisecondsSinceEpoch.toString(),
            title: name,
            notes: _notesController.text.trim(),
            dueDate: due,
          ),
        );

    if (_due == DueOption.tomorrow) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Saved for tomorrow')),
      );
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton.filledTonal(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.chevron_left),
                  ),
                  const SizedBox(width: 8),
                  const Text('Today',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                ],
              ),
              const SizedBox(height: 24),
              const Text('New task',
                  style: TextStyle(fontSize: 38, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              const Text('What do you need to get done?',
                  style: TextStyle(fontSize: 20)),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Task name',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w600)),
                        Text('Required', style: TextStyle(fontSize: 15)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _nameController,
                      maxLength: 60,
                      style: const TextStyle(fontSize: 20),
                      decoration: _fieldStyle(
                        "Plan next week's meals",
                        errorText:
                            _showError ? 'Please enter a task name' : null,
                      ),
                      onChanged: (_) {
                        if (_showError) setState(() => _showError = false);
                      },
                    ),
                    const SizedBox(height: 8),
                    const Text('60 characters max',
                        style: TextStyle(fontSize: 15)),
                    const SizedBox(height: 24),
                    const Text('Due date',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    DueDateSelector(
                      selected: _due,
                      onChanged: (o) => setState(() => _due = o),
                    ),
                    const SizedBox(height: 24),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Notes',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w600)),
                        Text('Optional', style: TextStyle(fontSize: 15)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _notesController,
                      maxLines: 6,
                      style: const TextStyle(fontSize: 18),
                      decoration: _fieldStyle('Add a detail to remember…'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: PrimaryButton(
            label: 'Save task',
            icon: Icons.check,
            onPressed: _save,
          ),
        ),
      ),
    );
  }
}
