import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];

  static const _storageKey = 'tasks';

  // Tasks that belong on the Today screen: no date, today, or overdue.
  bool _isVisibleToday(Task t) {
    final d = t.dueDate;
    if (d == null) return true;
    final now = DateTime.now();
    final tomorrowStart = DateTime(now.year, now.month, now.day + 1);
    return d.isBefore(tomorrowStart);
  }

  List<Task> get _todayTasks => _tasks.where(_isVisibleToday).toList();
  List<Task> get todo => _todayTasks.where((t) => !t.isDone).toList();
  List<Task> get completed => _todayTasks.where((t) => t.isDone).toList();
  int get total => _todayTasks.length;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) return;
    final list = jsonDecode(raw) as List<dynamic>;
    _tasks
      ..clear()
      ..addAll(list.map((e) => Task.fromJson(e as Map<String, dynamic>)));
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode(_tasks.map((t) => t.toJson()).toList()),
    );
  }

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
    _save();
  }

  void toggle(String id) {
    final i = _tasks.indexWhere((t) => t.id == id);
    if (i == -1) return;
    _tasks[i] = _tasks[i].copyWith(isDone: !_tasks[i].isDone);
    notifyListeners();
    _save();
  }

  Task? _lastDeletedTask;
  int? _lastDeletedIndex;

  void deleteTask(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    
    _lastDeletedTask = _tasks[index];
    _lastDeletedIndex = index;
    _tasks.removeAt(index);
    notifyListeners();
    _save();
  }

  void undoDelete() {
    if (_lastDeletedTask != null && _lastDeletedIndex != null) {
      _tasks.insert(_lastDeletedIndex!, _lastDeletedTask!);
      _lastDeletedTask = null;
      _lastDeletedIndex = null;
      notifyListeners();
      _save();
    }
  }
}
