import 'package:equatable/equatable.dart';

/// Holds all the data the UI needs to render the dashboard.
class StudentState extends Equatable {
  final String studentName;
  final String course;
  final int completedTasks;

  const StudentState({
    required this.studentName,
    required this.course,
    required this.completedTasks,
  });

  /// Initial state shown when the app first launches.
  factory StudentState.initial() => const StudentState(
        studentName: 'John Doe',
        course: 'Flutter Development',
        completedTasks: 0,
      );

  /// Derived status message based on [completedTasks].
  String get statusMessage {
    if (completedTasks == 0) return 'No tasks completed';
    if (completedTasks >= 1 && completedTasks <= 4) return 'Good Start!';
    return 'Excellent!';
  }

  StudentState copyWith({
    String? studentName,
    String? course,
    int? completedTasks,
  }) {
    return StudentState(
      studentName: studentName ?? this.studentName,
      course: course ?? this.course,
      completedTasks: completedTasks ?? this.completedTasks,
    );
  }

  @override
  List<Object?> get props => [studentName, course, completedTasks];
}
