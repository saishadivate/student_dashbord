import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/student_bloc.dart';
import 'bloc/student_event.dart';
import 'bloc/student_state.dart';
import 'widgets/status_widget.dart';
import 'widgets/student_card.dart';
import 'widgets/task_counter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      // BlocProvider makes a single StudentBloc instance available
      // to every widget below it in the tree.
      home: BlocProvider(
        create: (_) => StudentBloc(),
        child: const StudentDashboardScreen(),
      ),
    );
  }
}

class StudentDashboardScreen extends StatelessWidget {
  const StudentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Dashboard'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          // BlocBuilder rebuilds only this subtree whenever
          // StudentBloc emits a new StudentState — no setState().
          child: BlocBuilder<StudentBloc, StudentState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  StudentCard(
                    studentName: state.studentName,
                    course: state.course,
                    completedTasks: state.completedTasks,
                  ),
                  const SizedBox(height: 32),
                  TaskCounter(
                    completedTasks: state.completedTasks,
                    onAdd: () =>
                        context.read<StudentBloc>().add(const AddTask()),
                    onRemove: () =>
                        context.read<StudentBloc>().add(const RemoveTask()),
                    onReset: () =>
                        context.read<StudentBloc>().add(const ResetTasks()),
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: StatusWidget(
                      message: state.statusMessage,
                      completedTasks: state.completedTasks,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
