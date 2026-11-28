import 'package:calmly/data/database/db.dart';
import 'package:calmly/data/models/task.dart';

class TaskRepository {
  final Db db;

  const TaskRepository({required this.db});

  Future<List<Task>> getAll() async {
    final tempDB = await db.database;
    final rows = await tempDB.query(
      db.taskTable,
      orderBy: "due_date ASC, due_time ASC",
    );

    return rows.map(Task.fromMap).toList();
  }

  Future<int> insert(Task task) async {
    final tempDB = await db.database;

    return tempDB.insert(db.taskTable, task.toMapInsert());
  }

  Future<int> update(Task task) async {
    final tempDB = await db.database;

    return tempDB.update(
      db.taskTable,
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<int> delete(int id) async {
    final tempDB = await db.database;

    return tempDB.delete(db.taskTable, where: 'id = ?', whereArgs: [id]);
  }
}
