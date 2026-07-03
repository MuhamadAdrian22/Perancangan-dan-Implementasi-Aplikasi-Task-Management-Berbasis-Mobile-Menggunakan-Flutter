import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/task_model.dart';
import '../services/database_service.dart';
import 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(const TaskState());

  final DatabaseService database = DatabaseService.instance;

  List<Task> _allTasks = [];

  // ===========================
  // LOAD DATA
  // ===========================

  Future<void> loadTasks() async {
    emit(state.copyWith(isLoading: true));

    _allTasks = await database.getTasks();

    emit(
      state.copyWith(
        tasks: _allTasks,
        isLoading: false,
      ),
    );
  }

  // ===========================
  // ADD TASK
  // ===========================

  Future<void> addTask(Task task) async {
    await database.insertTask(task);
    await loadTasks();
  }

  // ===========================
  // UPDATE TASK
  // ===========================

  Future<void> updateTask(Task task) async {
    await database.updateTask(task);
    await loadTasks();
  }

  // ===========================
  // DELETE TASK
  // ===========================

  Future<void> deleteTask(int id) async {
    await database.deleteTask(id);
    await loadTasks();
  }

  // ===========================
  // TOGGLE STATUS
  // ===========================

  Future<void> toggleStatus(Task task) async {
    final updatedTask = task.copyWith(
      isCompleted: !task.isCompleted,
    );

    await database.updateTask(updatedTask);

    await loadTasks();
  }

  // ===========================
  // SEARCH
  // ===========================

  void searchTask(String keyword) {
    if (keyword.isEmpty) {
      emit(state.copyWith(tasks: _allTasks));
      return;
    }

    final result = _allTasks.where((task) {
      return task.title
              .toLowerCase()
              .contains(keyword.toLowerCase()) ||
          task.description
              .toLowerCase()
              .contains(keyword.toLowerCase());
    }).toList();

    emit(state.copyWith(tasks: result));
  }

  // ===========================
  // FILTER SEMUA
  // ===========================

  void showAll() {
    emit(state.copyWith(tasks: _allTasks));
  }

  // ===========================
  // FILTER SELESAI
  // ===========================

  void showCompleted() {
    final result = _allTasks.where((task) {
      return task.isCompleted;
    }).toList();

    emit(state.copyWith(tasks: result));
  }

  // ===========================
  // FILTER BELUM
  // ===========================

  void showUncompleted() {
    final result = _allTasks.where((task) {
      return !task.isCompleted;
    }).toList();

    emit(state.copyWith(tasks: result));
  }
}