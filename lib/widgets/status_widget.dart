import 'package:flutter/material.dart';

/// Shows the derived status message with a colour that matches
/// how well the student is doing.
class StatusWidget extends StatelessWidget {
  final String message;
  final int completedTasks;

  const StatusWidget({
    super.key,
    required this.message,
    required this.completedTasks,
  });

  Color _colorForStatus() {
    if (completedTasks == 0) return Colors.grey;
    if (completedTasks <= 4) return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: _colorForStatus().withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _colorForStatus()),
      ),
      child: Text(
        message,
        style: TextStyle(
          color: _colorForStatus(),
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}
