import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/task_model.dart';
import '../../data/repositories/task_repository.dart';

abstract class TaskState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TaskInitial extends TaskState {}

class TaskLoading extends TaskState {}

class TaskStreamActive extends TaskState {
  final List<TaskModel> tasks;
  TaskStreamActive(this.tasks);
  @override
  List<Object?> get props => [tasks];
}

class TaskError extends TaskState {
  final String message;
  TaskError(this.message);
  @override
  List<Object?> get props => [message];
}

class TaskCubit extends Cubit<TaskState> {
  final TaskRepository _repository;
  StreamSubscription<List<TaskModel>>? _taskSubscription;

  TaskCubit(this._repository) : super(TaskInitial());

  void watchTasks(String userId) {
    emit(TaskLoading());
    _taskSubscription?.cancel();

    _taskSubscription = _repository
        .watchTasks(userId)
        .listen(
          (tasks) {
            emit(TaskStreamActive(tasks));
          },
          onError: (error) {
            emit(TaskError('Stream error: $error'));
          },
        );
  }

  Future<void> addTask({
    required String title,
    required String description,
    required String userId,
  }) async {
    try {
      final task = TaskModel(
        id: '',
        title: title,
        description: description,
        isDone: false,
        createdAt: DateTime.now(),
        userId: userId,
      );
      await _repository.addTask(task);
    } catch (e) {
      emit(TaskError('Gagal menambahkan task: $e'));
    }
  }

  Future<void> toggleTask(
    String taskId,
    bool currentStatus,
    String userId,
  ) async {
    try {
      await _repository.toggleTaskDone(taskId, currentStatus);
    } catch (e) {
      emit(TaskError('Gagal update status: $e'));
    }
  }

  Future<void> deleteTask(String taskId, String userId) async {
    try {
      await _repository.deleteTask(taskId);
    } catch (e) {
      emit(TaskError('Gagal menghapus task: $e'));
    }
  }

  @override
  Future<void> close() {
    _taskSubscription?.cancel();
    return super.close();
  }
}
