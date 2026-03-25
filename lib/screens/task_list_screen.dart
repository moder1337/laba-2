import 'package:flutter/material.dart';
import '../models/task.dart';
import 'add_task_screen.dart';
import 'task_detail_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  int _currentScreen = 0; // 0 = список, 1 = додавання, 2 = деталі
  List<Task> tasks = [];
  Task? _selectedTask;

  @override
  void initState() {
    super.initState();
    // 8 завдань
    tasks.add(Task(
        id: '1',
        title: 'Завдання 1',
        description: 'Опис 1',
        isCompleted: true,
        category: 'Робота',
        date: DateTime.now(),
        priority: 'Високий'));
    tasks.add(Task(
        id: '2',
        title: 'Завдання 2',
        description: 'Опис 2',
        isCompleted: false,
        category: 'Покупки',
        date: DateTime.now(),
        priority: 'Середній'));
    tasks.add(Task(
        id: '3',
        title: 'Завдання 3',
        description: 'Опис 3',
        isCompleted: true,
        category: 'Навчання',
        date: DateTime.now(),
        priority: 'Високий'));
    tasks.add(Task(
        id: '4',
        title: 'Завдання 4',
        description: 'Опис 4',
        isCompleted: false,
        category: 'Особисте',
        date: DateTime.now(),
        priority: 'Низький'));
    tasks.add(Task(
        id: '5',
        title: 'Завдання 5',
        description: 'Опис 5',
        isCompleted: true,
        category: 'Навчання',
        date: DateTime.now(),
        priority: 'Високий'));
    tasks.add(Task(
        id: '6',
        title: 'Завдання 6',
        description: 'Опис 6',
        isCompleted: false,
        category: 'Особисте',
        date: DateTime.now(),
        priority: 'Низький'));
    tasks.add(Task(
        id: '7',
        title: 'Завдання 7',
        description: 'Опис 7',
        isCompleted: true,
        category: 'Навчання',
        date: DateTime.now(),
        priority: 'Високий'));
    tasks.add(Task(
        id: '8',
        title: 'Завдання 8',
        description: 'Опис 8',
        isCompleted: false,
        category: 'Особисте',
        date: DateTime.now(),
        priority: 'Низький'));
  }

  void _addTask(Task task) {
    setState(() {
      tasks.add(task);
      _currentScreen = 0;
    });
  }

  void _deleteTask(String id) {
    setState(() {
      tasks.removeWhere((task) => task.id == id);
      _currentScreen = 0;
    });
  }

  void _toggleTaskStatus(String id) {
    setState(() {
      final index = tasks.indexWhere((task) => task.id == id);
      if (index != -1) {
        tasks[index].isCompleted = !tasks[index].isCompleted;
      }
    });
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Робота':
        return Icons.work;
      case 'Особисте':
        return Icons.person;
      case 'Навчання':
        return Icons.school;
      case 'Покупки':
        return Icons.shopping_cart;
      default:
        return Icons.task;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Екран списку
    if (_currentScreen == 0) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Мої завдання"),
          centerTitle: true,
          actions: const [
            Padding(
                padding: EdgeInsets.only(right: 16), child: Icon(Icons.search))
          ],
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            final task = tasks[index];
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTask = task;
                  _currentScreen = 2;
                });
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: task.isCompleted,
                      onChanged: (_) => _toggleTaskStatus(task.id),
                      activeColor: Colors.deepPurple,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            task.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              decoration: task.isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                              "Створено: ${task.date.day}.${task.date.month}.${task.date.year}",
                              style: const TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                    Icon(_getCategoryIcon(task.category), color: Colors.blue),
                    const SizedBox(width: 10),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.black54),
                      onPressed: () => _deleteTask(task.id),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => setState(() => _currentScreen = 1),
          child: const Icon(Icons.add),
        ),
      );
    }
    // Екран додавання
    else if (_currentScreen == 1) {
      return AddTaskScreen(
        onSave: _addTask,
        onBack: () => setState(() => _currentScreen = 0),
      );
    }
    // Екран деталей
    else {
      return TaskDetailScreen(
        task: _selectedTask!,
        onDelete: () => _deleteTask(_selectedTask!.id),
        onToggle: () => _toggleTaskStatus(_selectedTask!.id),
        onBack: () => setState(() => _currentScreen = 0),
      );
    }
  }
}
