import 'package:flutter/material.dart';

class TaskEmpty extends StatelessWidget {
  const TaskEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: const Column(
        spacing: 8,
        children: [
          Icon(Icons.tablet_android_outlined, size: 80),
          Text('There Is No Tasks', style: TextStyle(fontSize: 45)),
        ],
      ),
    );
  }
}
