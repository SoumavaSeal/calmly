import 'package:calmly/data/models/project.dart';
import 'package:calmly/data/repositories/project_repository.dart';
import 'package:flutter/material.dart';

class ProjectProvider extends ChangeNotifier {
  final ProjectRepository repo;

  ProjectProvider({required this.repo});

  // Properties
  List<Project> _list = [];
  bool _isLoading = false;
  String? _error;

  // getters
  List<Project> get projects => List.unmodifiable(_list);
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
  Future<void> addProject(Project p) async {
    _error = null;

    notifyListeners();

    try {
      final int _id = await repo.insert(p);
      _list.add(p.copyWith(id: _id));
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // Update
  Future<void> updateProject(Project p) async {
    _error = null;

    notifyListeners();

    try {
      await repo.update(p);

      final int index = _list.indexWhere((item) => item.id == p.id);
      if (index != -1) {
        _list[index] = p;
      }

      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // Delete (soft delete)
  Future<void> deleteProject(int id) async {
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
