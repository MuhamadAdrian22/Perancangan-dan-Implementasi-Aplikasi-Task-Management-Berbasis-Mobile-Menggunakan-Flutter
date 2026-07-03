import 'package:flutter/material.dart';

import '../models/task_model.dart';

class DetailTaskPage extends StatelessWidget {
  final Task task;

  const DetailTaskPage({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Task"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              task.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                const Icon(Icons.calendar_today),
                const SizedBox(width: 10),
                Text(task.deadline),
              ],
            ),

            const SizedBox(height: 20),

            Chip(
              backgroundColor:
                  task.isCompleted ? Colors.green : Colors.orange,
              label: Text(
                task.isCompleted
                    ? "Selesai"
                    : "Belum Selesai",
                style: const TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Deskripsi",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              task.description,
              style: const TextStyle(fontSize: 16),
            ),

          ],
        ),
      ),
    );
  }
}