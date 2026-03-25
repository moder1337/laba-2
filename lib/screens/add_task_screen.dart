import 'package:flutter/material.dart';
import '../models/task.dart';

class AddTaskScreen extends StatefulWidget {
  final Function(Task) onSave;
  final VoidCallback onBack;
  const AddTaskScreen({super.key, required this.onSave, required this.onBack});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String selectedCategory = "Робота";
  String selectedPriority = "Високий";
  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Нове завдання"),
        backgroundColor: const Color.fromARGB(255, 238, 236, 243),
        centerTitle: true,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back), onPressed: widget.onBack),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Назва завдання"),
            const SizedBox(height: 8),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                  hintText: "Введіть назву",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12))),
            ),
            const SizedBox(height: 16),
            const Text("Опис"),
            const SizedBox(height: 8),
            TextField(
              controller: _descriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                  hintText: "Додайте опис",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12))),
            ),
            const SizedBox(height: 16),
            const Text("Категорія"),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _categoryItem("Робота", Icons.work),
                _categoryItem("Особисте", Icons.person),
                _categoryItem("Навчання", Icons.school),
                _categoryItem("Покупки", Icons.shopping_cart),
              ],
            ),
            const SizedBox(height: 16),
            const Text("Дата виконання"),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () async {
                final date = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100));
                if (date != null) setState(() => _selectedDate = date);
              },
              child: TextField(
                readOnly: true,
                controller: TextEditingController(
                    text:
                        '${_selectedDate.day}.${_selectedDate.month}.${_selectedDate.year}'),
                decoration: InputDecoration(
                    suffixIcon: const Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12))),
              ),
            ),
            const SizedBox(height: 16),
            const Text("Пріоритет"),
            const SizedBox(height: 8),
            Row(
              children: [
                _priorityButton("Високий"),
                const SizedBox(width: 8),
                _priorityButton("Середній"),
                const SizedBox(width: 8),
                _priorityButton("Низький"),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_titleController.text.isNotEmpty) {
                    widget.onSave(Task(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: _titleController.text,
                      description: _descriptionController.text,
                      isCompleted: false,
                      category: selectedCategory,
                      date: _selectedDate,
                      priority: selectedPriority,
                    ));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Введіть назву')));
                  }
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 16)),
                child: const Text("Створити завдання",
                    style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _categoryItem(String title, IconData icon) {
    final isSelected = selectedCategory == title;
    return GestureDetector(
      onTap: () => setState(() => selectedCategory = title),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color: isSelected ? Colors.orange : Colors.grey.shade300,
                    width: 2)),
            child: Icon(icon, color: isSelected ? Colors.orange : Colors.grey),
          ),
          const SizedBox(height: 4),
          Text(title),
        ],
      ),
    );
  }

  Widget _priorityButton(String title) {
    final isSelected = selectedPriority == title;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedPriority = title),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
                color: isSelected ? Colors.red : Colors.grey.shade300,
                width: 2),
          ),
          child: Text(title,
              style: TextStyle(color: isSelected ? Colors.red : Colors.grey)),
        ),
      ),
    );
  }
}
