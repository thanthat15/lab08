import 'package:flutter/material.dart';

import 'package:lab08/reorderable_dismissible.dart';

void main() {
  runApp(const TaskManagerApp());
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 19, 255, 109),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const ReorderableDismissibleList(),
    );
  }
}
