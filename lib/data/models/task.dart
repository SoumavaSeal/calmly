class Task {
  final int id;
  final String title;
  final int projectId;
  final int priority;

  /// Due date as milliseconds since epoch (start of the day).
  final int dueDate;

  /// Time as minutes since midnight (0 - 1439).
  final int time;

  /// Duration in minutes.
  final int duration;

  /// Whether the task has been completed.
  final bool isCompleted;

  const Task({
    required this.id,
    required this.title,
    required this.projectId,
    required this.priority,
    required this.dueDate,
    required this.time,
    required this.duration,
    required this.isCompleted,
  });

  factory Task.fromMap(Map<String, Object?> map) {
    return Task(
      id: map['id'] as int,
      title: map['title'] as String,
      projectId: map['project_id'] as int,
      priority: map['priority'] as int,
      dueDate: map['due_date'] as int,
      time: map['due_time'] as int,
      duration: map['duration'] as int,
      isCompleted: (map['is_completed'] as int? ?? 0) == 1,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'title': title,
      'project_id': projectId,
      'priority': priority,
      'due_date': dueDate,
      'due_time': time,
      'duration': duration,
      'is_completed': isCompleted ? 1 : 0,
    };
  }

  Map<String, Object?> toMapInsert() {
    return {
      'title': title,
      'project_id': projectId,
      'priority': priority,
      'due_date': dueDate,
      'due_time': time,
      'duration': duration,
      'is_completed': isCompleted ? 1 : 0,
    };
  }

  Task copyWith({
    int? id,
    String? title,
    int? projectId,
    int? priority,
    int? dueDate,
    int? time,
    int? duration,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      projectId: projectId ?? this.projectId,
      priority: priority ?? this.priority,
      dueDate: dueDate ?? this.dueDate,
      time: time ?? this.time,
      duration: duration ?? this.duration,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
