import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskDetailScreen extends StatelessWidget {
  final Task task;
  final VoidCallback onDelete;
  final VoidCallback onToggle;
  final VoidCallback onBack;

  const TaskDetailScreen(
      {super.key,
      required this.task,
      required this.onDelete,
      required this.onToggle,
      required this.onBack});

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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Деталі завдання'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 238, 236, 243),
        leading:
            IconButton(icon: const Icon(Icons.arrow_back), onPressed: onBack),
        actions: const [
          Padding(padding: EdgeInsets.only(right: 12), child: Icon(Icons.edit))
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
                radius: 50,
                backgroundColor: Colors.orange.withOpacity(0.2),
                child: Icon(_getCategoryIcon(task.category),
                    size: 40, color: Colors.orange)),
            const SizedBox(height: 16),
            Text(task.title,
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _tag(_getCategoryIcon(task.category), task.category,
                    Colors.orange),
                const SizedBox(width: 8),
                _tag(Icons.error, task.priority,
                    task.priority == 'Високий' ? Colors.red : Colors.grey),
              ],
            ),
            const SizedBox(height: 20),
            _card(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  const Text('Опис',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(task.description.isEmpty
                      ? 'Немає опису'
                      : task.description)
                ])),
            const SizedBox(height: 12),
            _card(
                child: Column(children: [
              ListTile(
                  leading: const Icon(Icons.edit, color: Colors.green),
                  title: const Text('Створено'),
                  subtitle: Text(
                      '${task.date.day}.${task.date.month}.${task.date.year}')),
              const Divider(),
              ListTile(
                  leading: const Icon(Icons.calendar_today, color: Colors.red),
                  title: const Text('Дедлайн'),
                  subtitle: Text(
                      '${task.date.day}.${task.date.month}.${task.date.year}'))
            ])),
            const SizedBox(height: 12),
            _card(
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                  const Row(children: [
                    Icon(Icons.check_circle, color: Colors.blue),
                    SizedBox(width: 8),
                    Text('Статус виконання')
                  ]),
                  Switch(value: task.isCompleted, onChanged: (_) => onToggle())
                ])),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                    child: OutlinedButton.icon(
                        onPressed: onBack,
                        icon: const Icon(Icons.arrow_back, color: Colors.blue),
                        label: const Text('Назад',
                            style: TextStyle(color: Colors.blue)),
                        style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.blue)))),
                const SizedBox(width: 10),
                Expanded(
                    child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red),
                        onPressed: () {
                          onDelete();
                          onBack();
                        },
                        icon: const Icon(Icons.delete, color: Colors.white),
                        label: const Text('Видалити',
                            style: TextStyle(color: Colors.white)))),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _tag(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20)),
      child: Row(children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(color: color))
      ]),
    );
  }

  Widget _card({required Widget child}) {
    return Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(padding: const EdgeInsets.all(12), child: child));
  }
}
