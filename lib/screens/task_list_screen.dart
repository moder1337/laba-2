import 'package:flutter/material.dart';
import '../models/task.dart';
import 'add_task_screen.dart';
import 'task_detail_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({Key? key}) : super(key: key);

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    // Додаємо тестові завдання
    tasks.add(Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Купити молоко',
      description: 'Не забути купити молоко в супермаркеті',
      isCompleted: false,
      category: 'Особисте',
      date: DateTime.now(),
    ));
    tasks.add(Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Підготувати звіт',
      description: 'Звіт для клієнта про виконану роботу',
      isCompleted: true,
      category: 'Робота',
      date: DateTime.now(),
    ));
    tasks.add(Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Вивчити Flutter',
      description: 'Пройди курс з Flutter розробки',
      isCompleted: false,
      category: 'Навчання',
      date: DateTime.now(),
    ));
  }

  void _toggleTaskStatus(String id) {
    setState(() {
      final index = tasks.indexWhere((task) => task.id == id);
      if (index != -1) {
        tasks[index].isCompleted = !tasks[index].isCompleted;
      }
    });
  }

  void _deleteTask(String id) {
    setState(() {
      tasks.removeWhere((task) => task.id == id);
    });
  }

  void _addTask(Task task) {
    setState(() {
      tasks.add(task);
    });
  }

  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: AddTaskScreen(
            onSave: (task) {
              _addTask(task);
              Navigator.pop(context);
            },
          ),
        ),
      ),
    );
  }

  void _showTaskDetail(Task task) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: TaskDetailScreen(task: task),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Робота':
        return Icons.work;
      case 'Особисте':
        return Icons.person;
      case 'Навчання':
        return Icons.school;
      default:
        return Icons.task;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мої завдання'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: tasks.isEmpty
          ? const Center(
              child: Text(
                'Немає завдань. Додайте нове!',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                      vertical: 4.0, horizontal: 8.0),
                  child: ListTile(
                    leading: Checkbox(
                      value: task.isCompleted,
                      onChanged: (_) => _toggleTaskStatus(task.id),
                    ),
                    title: Text(
                      task.title,
                      style: TextStyle(
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      'Створено: ${task.date.day}.${task.date.month}.${task.date.year}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getCategoryIcon(task.category),
                          color: Colors.blue,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteTask(task.id),
                        ),
                      ],
                    ),
                    onTap: () => _showTaskDetail(task),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
