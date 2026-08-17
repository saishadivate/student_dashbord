import 'package:flutter/material.dart';

/// Displays static-ish student info (name, course) plus the live
/// completed task count passed in from the BLoC state.
class StudentCard extends StatelessWidget {
  final String studentName;
  final String course;
  final int completedTasks;

  const StudentCard({
    super.key,
    required this.studentName,
    required this.course,
    required this.completedTasks,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Text(
                studentName.isNotEmpty ? studentName[0] : '?',
                style: const TextStyle(fontSize: 28, color: Colors.white),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    studentName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('Course: $course'),
                  const SizedBox(height: 4),
                  Text('Completed Tasks: $completedTasks'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
