import 'package:flutter/material.dart';

/// Purely presentational counter + buttons. It has no knowledge of
/// BLoC — it just receives the current count and callbacks, so it's
/// easy to reuse or test on its own.
class TaskCounter extends StatelessWidget {
  final int completedTasks;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final VoidCallback onReset;

  const TaskCounter({
    super.key,
    required this.completedTasks,
    required this.onAdd,
    required this.onRemove,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Completed Tasks: $completedTasks',
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: const Text('Add Task'),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: onRemove,
              icon: const Icon(Icons.remove),
              label: const Text('Remove Task'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Bonus: Reset Tasks button.
        TextButton.icon(
          onPressed: onReset,
          icon: const Icon(Icons.refresh),
          label: const Text('Reset Tasks'),
        ),
      ],
    );
  }
}
