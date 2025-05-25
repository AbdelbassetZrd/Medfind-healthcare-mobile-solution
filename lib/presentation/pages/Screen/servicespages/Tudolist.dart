import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:medifind/models/todo_item.dart';
import 'package:medifind/static/color.dart';

class TodoListPage extends StatefulWidget {
  const TodoListPage({Key? key}) : super(key: key);

  @override
  _TodoListPageState createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  late Box<TodoItem> _todoBox;

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _timeController = TextEditingController();
  TodoCategory _selectedCategory = TodoCategory.medication;

  @override
  void initState() {
    super.initState();
    _todoBox = Hive.box<TodoItem>('todoItemsBox');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  void _deleteTodoItem(int index) async {
    await _todoBox.deleteAt(index);
    setState(() {});
  }

  void _toggleCompletion(TodoItem item, bool? value) {
    item.isCompleted = value ?? false;
    item.save(); // Persist the update
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final horizontalPadding = screenWidth * 0.04;

    return Scaffold(
      backgroundColor: AppColor.color1,
      appBar: AppBar(
        backgroundColor: AppColor.color6,
        elevation: 0,
        title: const Text(
          "To Do List",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: _todoBox.listenable(),
        builder: (context, Box<TodoItem> box, _) {
          if (box.isEmpty) return _buildEmptyState();

          return ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            itemCount: box.length,
            itemBuilder: (context, index) {
              final item = box.getAt(index)!;
              return _buildTodoItem(item, index);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.color6,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => _showAddTaskDialog(context),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset('assets/tudolist.json'),
          const Text(
            "No tasks yet!",
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildTodoItem(TodoItem item, int index) {
    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: _getCategoryColor(item.category).withOpacity(0.2),
          child: Icon(_getCategoryIcon(item.category),
              color: _getCategoryColor(item.category)),
        ),
        title: Text(
          item.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: item.isCompleted ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.description,
                style: TextStyle(
                    decoration:
                        item.isCompleted ? TextDecoration.lineThrough : null)),
            Row(
              children: [
                Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(item.time,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600])),
              ],
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              value: item.isCompleted,
              onChanged: (value) => _toggleCompletion(item, value),
              activeColor: _getCategoryColor(item.category),
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.grey),
              onPressed: () => _deleteTodoItem(index),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showAddTaskDialog(BuildContext context) async {
    TodoCategory tempCategory = _selectedCategory;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) {
          return Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom),
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const Text("Add New Task",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                          labelText: "Task Title",
                          border: OutlineInputBorder()),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _descriptionController,
                      decoration: const InputDecoration(
                          labelText: "Description",
                          border: OutlineInputBorder()),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _timeController,
                      decoration: const InputDecoration(
                        labelText: "Time/Date",
                        suffixIcon: Icon(Icons.calendar_today),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Category",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 10,
                      children: TodoCategory.values.map((cat) {
                        return ChoiceChip(
                          label: Text(cat.name),
                          selected: tempCategory == cat,
                          onSelected: (_) =>
                              setModalState(() => tempCategory = cat),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.color6),
                      onPressed: () async {
                        if (_titleController.text.trim().isNotEmpty) {
                          final newItem = TodoItem(
                            title: _titleController.text.trim(),
                            description: _descriptionController.text.trim(),
                            time: _timeController.text.trim().isEmpty
                                ? "Today"
                                : _timeController.text.trim(),
                            category: tempCategory,
                            isCompleted: false,
                          );

                          await _todoBox.add(newItem);
                          _titleController.clear();
                          _descriptionController.clear();
                          _timeController.clear();
                          Navigator.pop(context);
                        }
                      },
                      child: const Text("Add Task",
                          style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Color _getCategoryColor(TodoCategory category) {
    switch (category) {
      case TodoCategory.medication:
        return const Color(0xFFFFA726);
      case TodoCategory.healthCheck:
        return const Color(0xFF42A5F5);
      case TodoCategory.appointment:
        return const Color(0xFFEC407A);
      case TodoCategory.pharmacy:
        return const Color(0xFF66BB6A);
    }
  }

  IconData _getCategoryIcon(TodoCategory category) {
    switch (category) {
      case TodoCategory.medication:
        return Icons.medication;
      case TodoCategory.healthCheck:
        return Icons.favorite;
      case TodoCategory.appointment:
        return Icons.calendar_today;
      case TodoCategory.pharmacy:
        return Icons.local_pharmacy;
    }
  }
}
