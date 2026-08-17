import 'package:flutter_bloc/flutter_bloc.dart';

import 'student_event.dart';
import 'student_state.dart';

/// The single source of truth for the Student Dashboard screen.
///
/// All UI updates go through events -> this bloc -> a new state,
/// so the widgets never call setState().
class StudentBloc extends Bloc<StudentEvent, StudentState> {
  StudentBloc() : super(StudentState.initial()) {
    on<AddTask>(_onAddTask);
    on<RemoveTask>(_onRemoveTask);
    on<ResetTasks>(_onResetTasks);
  }

  void _onAddTask(AddTask event, Emitter<StudentState> emit) {
    emit(state.copyWith(completedTasks: state.completedTasks + 1));
  }

  void _onRemoveTask(RemoveTask event, Emitter<StudentState> emit) {
    // Counter cannot go below 0.
    if (state.completedTasks > 0) {
      emit(state.copyWith(completedTasks: state.completedTasks - 1));
    }
  }

  void _onResetTasks(ResetTasks event, Emitter<StudentState> emit) {
    emit(state.copyWith(completedTasks: 0));
  }
}
