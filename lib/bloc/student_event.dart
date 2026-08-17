import 'package:equatable/equatable.dart';

/// Base class for all events handled by [StudentBloc].
abstract class StudentEvent extends Equatable {
  const StudentEvent();

  @override
  List<Object?> get props => [];
}

/// Fired when the user taps "+ Add Task".
class AddTask extends StudentEvent {
  const AddTask();
}

/// Fired when the user taps "- Remove Task".
class RemoveTask extends StudentEvent {
  const RemoveTask();
}

/// Fired when the user taps the bonus "Reset Tasks" button.
class ResetTasks extends StudentEvent {
  const ResetTasks();
}
