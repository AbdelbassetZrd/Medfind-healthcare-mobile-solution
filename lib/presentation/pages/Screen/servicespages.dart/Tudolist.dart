import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:medifind/static/color.dart';

class TodoListPage extends StatefulWidget {
  const TodoListPage({Key? key}) : super(key: key);

  @override
  _TodoListPageState createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  final List<TodoItem> _todoItems = [];

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  TodoCategory _selectedCategory = TodoCategory.medication;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  void _deleteTodoItem(int index) {
    setState(() {
      _todoItems.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final horizontalPadding = screenWidth * 0.04;

    return Scaffold(
      backgroundColor: const Color(0xFF0A2855),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7C9CD9),
        elevation: 0,
        title: const Text(
          "To Do List",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              decoration: BoxDecoration(
                color: AppColor.color1,
              ),
              child: _todoItems.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: EdgeInsets.only(top: screenHeight * 0.02),
                      itemCount: _todoItems.length,
                      itemBuilder: (context, index) {
                        return _buildTodoItem(_todoItems[index]);
                      },
                    ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF7C9CD9),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => _showAddTaskDialog(context),
      ),
    );
  }

  Widget _buildEmptyState() {
    // Page Emtpy
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset('assets/tudolist.json'),
          Text(
            "No tasks yet!",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodoItem(TodoItem item) {
    int index = _todoItems.indexOf(item);
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: _getCategoryColor(item.category).withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            _getCategoryIcon(item.category),
            color: _getCategoryColor(item.category),
          ),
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
            Text(
              item.description,
              style: TextStyle(
                color: Colors.grey[600],
                decoration:
                    item.isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 14,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 4),
                Text(
                  item.time,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              value: item.isCompleted,
              onChanged: (value) {
                setState(() {
                  item.isCompleted = value ?? false;
                });
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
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

  Color _getCategoryColor(TodoCategory category) {
    switch (category) {
      case TodoCategory.medication:
        return const Color(0xFFFFA726); // Orange
      case TodoCategory.healthCheck:
        return const Color(0xFF42A5F5); // Blue
      case TodoCategory.appointment:
        return const Color(0xFFEC407A); // Pink
      case TodoCategory.pharmacy:
        return const Color(0xFF66BB6A); // Green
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

  void _showAddTaskDialog(BuildContext context) {
    TodoCategory tempCategory = _selectedCategory;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              padding: EdgeInsets.all(screenWidth * 0.05),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Add New Task",
                    style: TextStyle(
                      fontSize: screenWidth * 0.055,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0A2855),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  TextField(
                    controller: _titleController,
                    style: TextStyle(fontSize: screenWidth * 0.045),
                    decoration: InputDecoration(
                      labelText: "Task Title",
                      labelStyle: TextStyle(fontSize: screenWidth * 0.04),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.015),
                  TextField(
                    controller: _descriptionController,
                    style: TextStyle(fontSize: screenWidth * 0.042),
                    decoration: InputDecoration(
                      labelText: "Description (Optional)",
                      labelStyle: TextStyle(fontSize: screenWidth * 0.038),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.015),
                  TextField(
                    controller: _timeController,
                    style: TextStyle(fontSize: screenWidth * 0.042),
                    decoration: InputDecoration(
                      labelText: "Time/Date",
                      labelStyle: TextStyle(fontSize: screenWidth * 0.038),
                      border: const OutlineInputBorder(),
                      suffixIcon:
                          Icon(Icons.calendar_today, size: screenWidth * 0.06),
                    ),
                    onTap: () {
                      // Show date/time picker
                    },
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  Text(
                    "Category:",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth * 0.042,
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  SizedBox(
                    height: screenHeight * 0.08,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildCategoryOptionModal(
                            TodoCategory.medication, "Medication", tempCategory,
                            (cat) {
                          setModalState(() {
                            tempCategory = cat;
                          });
                        }),
                        _buildCategoryOptionModal(TodoCategory.healthCheck,
                            "Health Check", tempCategory, (cat) {
                          setModalState(() {
                            tempCategory = cat;
                          });
                        }),
                        _buildCategoryOptionModal(TodoCategory.appointment,
                            "Appointment", tempCategory, (cat) {
                          setModalState(() {
                            tempCategory = cat;
                          });
                        }),
                        _buildCategoryOptionModal(
                            TodoCategory.pharmacy, "Pharmacy", tempCategory,
                            (cat) {
                          setModalState(() {
                            tempCategory = cat;
                          });
                        }),
                      ],
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.025),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7C9CD9),
                        padding: EdgeInsets.symmetric(
                            vertical: screenHeight * 0.022),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(screenWidth * 0.03),
                        ),
                      ),
                      onPressed: () {
                        if (_titleController.text.isNotEmpty) {
                          setState(() {
                            _selectedCategory = tempCategory;
                            _todoItems.add(
                              TodoItem(
                                title: _titleController.text,
                                description: _descriptionController.text,
                                time: _timeController.text.isNotEmpty
                                    ? _timeController.text
                                    : "Today",
                                category: tempCategory,
                                isCompleted: false,
                              ),
                            );
                          });
                          _titleController.clear();
                          _descriptionController.clear();
                          _timeController.clear();
                          Navigator.pop(context);
                        }
                      },
                      child: Text(
                        "Add Task",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: screenWidth * 0.045,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryOptionModal(
    TodoCategory category,
    String label,
    TodoCategory selected,
    void Function(TodoCategory) onTap,
  ) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSelected = selected == category;
    return GestureDetector(
      onTap: () => onTap(category),
      child: Container(
        width: screenWidth * 0.4,
        margin: EdgeInsets.only(right: screenWidth * 0.025),
        padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.04, vertical: screenHeight * 0.012),
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.1),
          borderRadius: BorderRadius.circular(screenWidth * 0.03),
          border: Border.all(
            color: isSelected
                ? _getCategoryColor(category)
                : Colors.grey.withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Icon(
              _getCategoryIcon(category),
              color: isSelected ? _getCategoryColor(category) : Colors.grey,
              size: screenWidth * 0.055,
            ),
            SizedBox(width: screenWidth * 0.02),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? _getCategoryColor(category) : Colors.grey,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: screenWidth * 0.032,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Model class for Todo items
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

// Enum for Todo categories
enum TodoCategory {
  medication,
  healthCheck,
  appointment,
  pharmacy,
}
