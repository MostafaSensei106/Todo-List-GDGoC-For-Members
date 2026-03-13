import 'package:flutter/material.dart';
import 'package:online_gdg/core/models/task_mode.dart';
import 'package:online_gdg/core/widgets/buttons/custom_button.dart';
import 'package:online_gdg/mod/home/ui/widgets/task_empty.dart';
import 'package:online_gdg/mod/home/ui/widgets/todo_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<TaskModel> _taskList = [];
  final TextEditingController _controller = TextEditingController();

  void _addTask() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _taskList.add(
          TaskModel(
            id: DateTime.now().toString(),
            title: _controller.text,
            isDone: false,
          ),
        );
        _controller.clear();
        Navigator.pop(context);
      });
    }
  }

  void _showAddTaskDilog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            CustomTextField(controller: _controller),
            CustomButton(addTask: _addTask),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('My Todo List')),

      body: _taskList.isEmpty
          ? TaskEmpty()
          : ListView.builder(
              itemCount: _taskList.length,
              itemBuilder: (context, index) => TodoItem(
                task: _taskList[index],
                onToggle: (val) {
                  setState(() => _taskList[index].toggleDone());
                },
                onDelete: () {
                  setState(() => _taskList.removeAt(index));
                },
              ),
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDilog,
        child: Icon(Icons.add),
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, required TextEditingController controller})
    : _controller = controller;

  final TextEditingController _controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      autofocus: true,
      decoration: InputDecoration(
        label: Text('What need to be done?'),
        prefixIcon: Icon(Icons.task_outlined),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        hintText: 'What need to be done?',
      ),
    );
  }
}
