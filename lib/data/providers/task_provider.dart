import 'package:calmly/data/models/task.dart';
import 'package:calmly/data/repositories/task_repository.dart';
import 'package:flutter/material.dart';

class TaskProvider extends ChangeNotifier {
  final TaskRepository repo;

  TaskProvider({required this.repo});

  // Properties
  List<Task> _list = [];
  bool _isLoading = false;
  String? _error;

  // getters
  List<Task> get tasks => List.unmodifiable(_list);
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Read
  Future<void> loadAll() async {
    _isLoading = true;
    _error = null;

    notifyListeners();

    try {
      _list = await repo.getAll();
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;

    notifyListeners();
  }

  // Create
  Future<void> addTask(Task t) async {
    _error = null;

    notifyListeners();

    try {
      final int newId = await repo.insert(t);
      _list.add(t.copyWith(id: newId));
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // Update
  Future<void> updateTask(Task t) async {
    _error = null;

    notifyListeners();

    try {
      await repo.update(t);

      final int index = _list.indexWhere((item) => item.id == t.id);
      if (index != -1) {
        _list[index] = t;
      }

      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // Delete
  Future<void> deleteTask(int id) async {
    _error = null;

    notifyListeners();

    try {
      await repo.delete(id);
      _list.removeWhere((item) => item.id == id);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }
}
