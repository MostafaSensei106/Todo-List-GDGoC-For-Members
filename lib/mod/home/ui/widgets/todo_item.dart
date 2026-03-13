import 'package:flutter/material.dart';
import 'package:online_gdg/core/models/task_mode.dart';

class TodoItem extends StatelessWidget {
  final TaskModel task;
  final Function(bool?) onToggle;
  final VoidCallback onDelete;
  const TodoItem({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: ListTile(
        leading: Checkbox(value: task.isDone, onChanged: onToggle),
        title: Text(
          task.title,
          style: task.isDone
              ? TextStyle(decoration: TextDecoration.lineThrough)
              : null,
        ),
        trailing: IconButton.filledTonal(
          onPressed: onDelete,
          icon: Icon(Icons.delete_outline),
        ),
      ),
    );
  }
}
