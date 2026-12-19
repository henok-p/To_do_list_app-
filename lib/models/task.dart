class Task {
  final String id;
  final String title;
  final String category;
  final String? time;
  final String notes;
  final DateTime? dueDate;
  final bool isDone;

  const Task({
    required this.id,
    required this.title,
    this.category = 'Personal',
    this.time,
    this.notes = '',
    this.dueDate,
    this.isDone = false,
  });

  Task copyWith({bool? isDone}) => Task(
        id: id,
        title: title,
        category: category,
        time: time,
        notes: notes,
        dueDate: dueDate,
        isDone: isDone ?? this.isDone,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'time': time,
        'notes': notes,
        'dueDate': dueDate?.toIso8601String(),
        'isDone': isDone,
      };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json['id'] as String,
        title: json['title'] as String,
        category: json['category'] as String? ?? 'Personal',
        time: json['time'] as String?,
        notes: json['notes'] as String? ?? '',
        dueDate: json['dueDate'] == null
            ? null
            : DateTime.parse(json['dueDate'] as String),
        isDone: json['isDone'] as bool? ?? false,
      );
}
