import 'package:hive/hive.dart';

part 'todo_item.g.dart';

@HiveType(typeId: 1)
enum TodoCategory {
  @HiveField(0)
  medication,

  @HiveField(1)
  healthCheck,

  @HiveField(2)
  appointment,

  @HiveField(3)
  pharmacy,
}

@HiveType(typeId: 2)
class TodoItem extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String description;

  @HiveField(2)
  String time;

  @HiveField(3)
  bool isCompleted;

  @HiveField(4)
  TodoCategory category;

  TodoItem({
    required this.title,
    required this.description,
    required this.time,
    required this.isCompleted,
    required this.category,
  });
}
