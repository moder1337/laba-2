class Task {
  final String id;
  String title;
  String description;
  bool isCompleted;
  String category;
  DateTime date;
  String priority;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.category,
    required this.date,
    this.priority = 'Середній',
  });
}
