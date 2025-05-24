
class TodoItem {
  String title;
  String description;
  String time;
  bool isCompleted;
  TodoCategory category;

  TodoItem({
    required this.title,
    required this.description,
    required this.time,
    required this.isCompleted,
    required this.category,
  });
}


enum TodoCategory {
  medication,
  healthCheck,
  appointment,
  pharmacy,
}
